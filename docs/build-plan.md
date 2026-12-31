# My Manager: build plan

Status: approved on 25 December 2026. All phases (0 to 7) are built.

- **App:** My Manager, `com.dovahs.manager`
- **Platform:** Android, built with Flutter
- **Data:** stored on the phone, with no server
- **Mockup:** https://claude.ai/artifact/1eccWqTTKadLTFa6d3FsF5

## 1. What the MVP includes

| Area | Included |
|---|---|
| Home | Left to pay this month, already paid, month stepper, average per month, needs attention, next renewals |
| Subscriptions | List with search, filter and sort; add, edit, details, pause, resume, mark cancelled, delete |
| Your lists | Categories, flairs, payment methods: add, edit, archive, delete |
| Reminders | Defaults in Settings, changeable on each subscription |
| Backup | Save to a file, restore from a file, nudge after 30 days |
| Settings | Default currency; date format; system, light, dark or Amoled theme |

**Not in the MVP:** expenses, budgets, owed/lent, "my share", charts, automatic backup to a folder, backup password, app lock, bank or SMS import, Windows app.

**Added since the mockup:** a Delete option on the details screen. Expired keeps the history; Delete removes the subscription and its payments permanently, after a warning.

## 2. How it behaves

### Renewals
- **Autopay:** when the date passes, the app logs a payment and moves to the next date. If you haven't opened the app for a while, it logs each renewal it missed.
- **Manual:** the app asks "Did you renew?". Yes logs the payment and moves the date. No sets the status to Expired.
- **Month ends:** a plan billed on the 31st renews on the 28th or 29th in February, then returns to the 31st.
- **Adding with a past date:** the date moves forward, but no past payments are made up.
- **Logged payments** can be corrected or removed. Skipping a renewal moves the date without logging a payment.

### Statuses
| Status | When the date passes |
|---|---|
| Trial | Becomes Active and logs the first payment. A manual trial asks first |
| Active | Renews as above |
| Paused | Nothing happens, unless a "resume on" date is set |
| Cancelled | Becomes Expired |
| Expired | Nothing happens |

### Prices and currency
- A new price applies from the next renewal. Old payments keep their amounts.
- A missing price is allowed. It is flagged on Home and left out of totals.
- A subscription in another currency carries an exchange rate that you type in. Each payment keeps the rate used at the time.
- If you change the default currency, the app asks for a rate for existing subscriptions, so totals stay correct.

### Categories and flairs
| | Name | Colour | Icon | Per item |
|---|---|---|---|---|
| Category | Yes | Yes | Yes | One |
| Flair | Yes | Yes | No | Many |

- There are 18 colours, each in a dark and a light shade. The picked colour looks the same in every theme.
- Icons and colours can be reused. The icon picker marks icons already in use.
- Deleting a used category or payment method asks where its items should go. Deleting a flair removes it from its items.
- Archived entries disappear from pickers but stay on existing items.
- Each category can be shown or hidden per module.

### Dates and themes
- Dates show as dd/mm/yyyy unless another format is picked in Settings: mm/dd/yyyy, yyyy-mm-dd or 6 Jan 2027. The choice also applies to typed dates and reminders.
- Amoled is the dark theme on pure black. System follows the phone and uses light or dark, never Amoled.

### Reminders
- Defaults: 3 days before and on the day, plus 7 days before for semi-annual and annual plans. All are set for 9:00, and the time can be changed. Android may deliver them up to an hour late to save battery.
- Cancelled subscriptions get one reminder before access ends.
- The app always schedules at least the next renewal of every subscription, plus any others within 90 days. It refreshes these after every change and each time it opens.

### Backup and restore
- A backup is one file holding a full copy of the database. You choose where to save it, or share it to another app. It is named like `my-mng-bkp 2026-12-31.db`, always year first, so files sort by date. The Dev app uses `my-mng-dev-bkp`.
- Restore checks that the file is a valid My Manager backup, shows its date and contents, and saves your current data before replacing it.
- Backups from older versions of the app are upgraded on restore. Backups from a newer version are refused with a clear message.
- Android's own Google Drive copy stays on as an extra.

## 3. Technical choices

| Need | Choice | Version that fits |
|---|---|---|
| Database | `drift`, `drift_flutter` (SQLite) | 2.34.0, 0.3.1 |
| State | `flutter_riverpod` | 3.3.2 |
| Reminders | `flutter_local_notifications`, `timezone` | 22.3.3, 0.11.2 |
| Backup files | `file_picker`, `share_plus` | 13.6.3, 13.3.1 |
| Dates and money format | `intl` | 0.20.3 |

Checked in phase 0: these are the newest versions that work with the installed Flutter 3.41.6, so no Flutter upgrade is needed.

- Money is stored as whole paise, never decimals.
- Renewal dates are stored as dates without a time, so time zones can't shift them.
- The app uses the phone's own font, so nothing needs downloading.

### Data tables
- `subscriptions`: name, status, cycle, next date, billing day, price, currency, rate, renewal type, category, payment method, notes, resume date
- `payments`: subscription, date, amount, currency, rate
- `price_changes`: subscription, price, start date
- `subscription_reminders`: subscription, days before
- `categories`, `flairs`, `payment_methods`, `subscription_flairs`
- `settings`

### Room for later modules
- Categories, flairs and payment methods don't belong to subscriptions, so expenses and budgets can use them directly.
- Each subscription payment can appear as an expense later without being entered twice.
- Every new module gets its own folder and tables, added through a database upgrade that keeps existing data.

### Folder layout
```
lib/
  core/        theme, money, dates, shared widgets
  data/        database, tables, upgrades, backup
  features/
    home/
    subscriptions/
    lists/     categories, flairs, payment methods
    reminders/
    settings/
test/
```

## 4. Build phases

Each phase ends with something you can check. I stop there and wait for your go-ahead.

| # | Phase | Done when |
|---|---|---|
| 0 | **Setup:** check Flutter, create the project, start local git, three empty tabs | App opens on your phone |
| 1 | **Core:** database, renewal dates, totals, statuses | Tests pass, including month ends, leap years and missed renewals |
| 2 | **Your lists and theme:** categories, flairs, payment methods, light and dark | You can add, edit, archive and delete each one |
| 3 | **Subscriptions:** list, add/edit, details, all actions | You can enter your own subscriptions, and they show correctly |
| 4 | **Home:** totals, month stepper, needs attention | Totals match a hand calculation |
| 5 | **Reminders** | Reminders arrive on your phone, including after a restart |
| 6 | **Backup and restore** | Back up, uninstall, reinstall, restore: everything returns |
| 7 | **Release:** signing key, app icon, final APK | Signed app installed on your phone |

Before phase 7 the phone runs a test build with a different signature. Moving to the signed app means uninstalling the test build, so we back up first and restore afterwards.

## 5. Risks

| Risk | What we do |
|---|---|
| ColorOS may stop background reminders to save battery | Test on your phone in phase 5. If needed, the app explains which battery setting to change |
| Losing the signing key means updates need an uninstall | You keep a copy of the key off this computer. It never goes into git |
| A database upgrade could damage data | Every upgrade gets a test, and the app saves a copy first |
| Backups kept only on the phone are lost with it | The backup screen says so and offers sharing |

## 6. What approval covers

Approving this plan lets me start **phase 0 only**: run Flutter checks, create the project in `D:\Projects\my-manager`, and make local git commits. Nothing is pushed online. An upgrade of Flutter would be asked separately.
