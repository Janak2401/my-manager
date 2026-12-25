# Creates the key that signs release builds. Run it once, and keep a copy of
# the key file and its password off this computer: without them, a new version
# cannot be installed over the old one.
#
# The key is kept outside the project. The password goes in key.properties,
# which git ignores.
$ErrorActionPreference = 'Stop'

$folder = Join-Path $env:USERPROFILE 'my-manager-key'
$key = Join-Path $folder 'my-manager.jks'
$properties = Join-Path $PSScriptRoot 'key.properties'

if ((Test-Path $key) -or (Test-Path $properties)) {
    throw "A key is already set up ($key or $properties exists). Nothing was changed."
}

function Read-Password($prompt) {
    $secure = Read-Host $prompt -AsSecureString
    [System.Net.NetworkCredential]::new('', $secure).Password
}

while ($true) {
    $password = Read-Password 'Choose a password for the signing key (it stays hidden)'
    if ($password -cnotmatch '^[!-~]{8,}$') {
        Write-Host 'Use at least 8 letters, digits or symbols, without spaces.'
    } elseif ($password -cne (Read-Password 'Type it again')) {
        Write-Host 'They do not match. Try again.'
    } else {
        break
    }
}

New-Item -ItemType Directory -Force $folder | Out-Null
$env:MY_MANAGER_KEY_PASSWORD = $password
try {
    keytool -genkeypair -keystore $key -storetype PKCS12 -alias my-manager `
        -keyalg RSA -keysize 4096 -validity 36500 -dname 'CN=My Manager, O=dovahs' `
        '-storepass:env' MY_MANAGER_KEY_PASSWORD
    if ($LASTEXITCODE -ne 0) { throw 'keytool could not create the key.' }
} finally {
    Remove-Item Env:MY_MANAGER_KEY_PASSWORD
}

# A backslash has to be doubled in a properties file.
$lines = @(
    "storeFile=$($key.Replace('\', '/'))"
    'keyAlias=my-manager'
    "password=$($password.Replace('\', '\\'))"
)
[System.IO.File]::WriteAllText($properties, ($lines -join "`n") + "`n")

Write-Host "Done. Now copy $key somewhere off this computer, and save the password."
