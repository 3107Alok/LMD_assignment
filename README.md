# Last Minutes Deal — Payment Page

A pixel-matched Flutter implementation of the **LMD Payment Page** UI, built from a Figma design spec.
Font: **Plus Jakarta Sans** via `google_fonts`.

---

## 📸 Overview

The app renders a mobile payment checkout screen (390 px wide) that includes:

- **Header** — Brand logo + action icons (wishlist, notifications, profile)
- **Navigation + Page Title** — Back button + countdown timer subtitle
- **Section 1 · Contact Details** — User info card with a Change button
- **Section 2 · Payment Method** — Toggle between "Pay at Restaurant" and "Cashfree Payments"
- **Section 3 · Important Information** — Policy bullet points
- **Booking Summary** — Restaurant preview, quick specs, price breakdown, savings & timer alerts
- **Sticky Footer** — Total amount + Confirm Booking CTA

---

## 🗂 Project Structure

```
LMD_assignment/
├── lib/
│   └── main.dart          # All UI code — single-file architecture
├── android/               # Android platform config
├── ios/                   # iOS platform config
├── test/
│   └── widget_test.dart
├── pubspec.yaml           # Dependencies
├── pubspec.lock
├── analysis_options.yaml
└── README.md
```

> All widgets live in `lib/main.dart`. For a production app, split into
> `lib/pages/`, `lib/widgets/`, and `lib/theme/` as the app grows.

---

## 🧩 Widget Architecture

```
MyApp
└── PaymentPage (StatefulWidget)
    ├── _MainHeader           — Logo + 3 icon buttons
    ├── _NavAndTitle          — Back nav + heading + timer subtitle
    ├── _ContactDetailsCard   — Avatar + name/phone/email + Change
    ├── _PaymentMethodCard    — Two selectable payment options
    │   ├── _restaurantOption()  — Pay at Partner (always highlighted)
    │   └── _onlineOption()      — Cashfree Payments (toggle)
    ├── _ImportantInfoCard    — Bullet point policy list
    ├── _BookingSummaryCard   — Full booking breakdown
    │   ├── _restaurantPreview()
    │   ├── _quickSpecs()
    │   ├── _priceDetails()
    │   ├── _savingsAlert()
    │   └── _timerNote()
    └── _StickyFooter         — Total + Confirm Booking button
```

**Shared helpers:**
- `_Card` — Reusable white card wrapper (border, shadow, radius 8)
- `_sectionHeading()` — Section title text style factory
- `pjs(...)` — Global `TextStyle` factory using `GoogleFonts.plusJakartaSans`
- `AppColors` — Central design token class (all colours in one place)

---

## 🎨 Color System (`AppColors`)

| Token | Hex | Used for |
|---|---|---|
| `bg` | `#F7F9FC` | Page background |
| `white` | `#FFFFFF` | Cards, header, footer |
| `pink` | `#E91E63` | Primary CTA, selected border, radio |
| `pinkBgLight` | `#FDF2F8` | Selected payment card bg, savings alert |
| `pinkBorderLight` | `#FCE7F3` | Savings alert border |
| `black` | `#000000` | Payment icons |
| `textDark` | `#111827` | Headings, strong values |
| `textBody` | `#1F2937` | Back button, secondary labels |
| `textGrey` | `#4B5563` | Body text, bullet points, header icons |
| `textGreyLight` | `#6B7280` | Muted labels, contact info |
| `textGreyLighter` | `#9CA3AF` | Payment badge text, spec icons |
| `borderLight` | `#F3F4F6` | Card borders, dividers |
| `borderGrey` | `#E5E7EB` | Online payment option border |
| `green` | `#16A34A` | Discount values |
| `greenDark` | `#15803D` | RECOMMENDED badge text, savings check |
| `greenBg` | `#DCFCE7` | RECOMMENDED badge bg |
| `greenBgLight` | `#F0FDF4` | Footer savings badge bg |
| `blue` | `#2563EB` | Buffet tag, timer text |
| `blueBg` | `#EFF6FF` | Timer note bg, Buffet tag bg |
| `blueBorder` | `#DBEAFE` | Timer note border |

---

## 🔤 Typography

All text uses **Plus Jakarta Sans** loaded via `google_fonts`.
The `pjs()` helper maps Figma's `font-size / line-height / weight / color` directly:

```dart
pjs(
  size: 16,
  weight: FontWeight.w700,
  color: AppColors.textDark,
  height: 24 / 16,   // line-height ÷ font-size = Flutter height
)
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^6.2.1      # Plus Jakarta Sans
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.11.0`
- Dart SDK `^3.11.0`

### Setup & Run

```bash
# 1. Clone the repo
git clone https://github.com/3107Alok/LMD_assignment.git
cd LMD_assignment

# 2. Install dependencies
flutter pub get

# 3. Run on a connected device / emulator
flutter run

# 4. Run on Chrome (web)
flutter run -d chrome
```

### Hot Reload

While the app is running, press **`r`** to hot reload or **`R`** for a full restart.

---

## 🔧 State Management

`PaymentPage` is a `StatefulWidget` with a single piece of state:

```dart
String _selectedMethod = 'restaurant'; // 'restaurant' | 'online'
```

Tapping either payment option calls `setState()` to update `_selectedMethod`, which is passed down to `_PaymentMethodCard` via a `ValueChanged<String>` callback — keeping state at the page level.

---

## ✅ Code Quality Notes

- All colours referenced via `AppColors` tokens — no raw hex literals in widget code.
- `withOpacity()` (deprecated) replaced with `withValues(alpha:)` throughout.
- Payment badges use `Wrap` instead of `Row` to handle narrow screens without overflow.
- Scrollable content has bottom padding so the sticky footer never obscures the last card.
- `flutter analyze` — **No issues found.**

---

## 📝 TODOs (for production wiring)

- [ ] Replace hardcoded booking data with a state-management solution (Riverpod / BLoC)
- [ ] Wire "Confirm Booking" to a real payment/booking API
- [ ] Add real restaurant image asset instead of the placeholder icon
- [ ] Add countdown timer logic for the 10-minute table hold
- [ ] Add form validation for the contact details "Change" flow
