# 📱 LMD Payment Page — Flutter Learning Project

> Built as a **learning exercise** to practice Flutter UI development by implementing a real-world Figma design from scratch.

---

## 🎯 What I Built

A **pixel-matched payment checkout screen** for the *Last Minutes Deal* app — a restaurant booking platform.  
The goal was to take a complete Figma design spec and translate it into a working Flutter UI as accurately as possible.

---

## 🧠 What I Learned

### Flutter UI Fundamentals
- Building complex layouts using `Column`, `Row`, `Stack`, and `Expanded`
- Using `SingleChildScrollView` with a `Stack`-based sticky footer overlay
- `SafeArea` for proper status bar handling on different devices

### Widget Composition
- Breaking a large screen into small, focused private widgets (`_MainHeader`, `_Card`, `_StickyFooter`, etc.)
- Creating reusable helper widgets (`_Card`) and style factories (`pjs()`, `_sectionHeading()`)
- Using `StatefulWidget` with `setState()` for interactive payment method selection

### Design System Implementation
- Building a centralized color token class (`AppColors`) — no raw hex values scattered in code
- Mapping Figma's `font-size / line-height` to Flutter's `TextStyle height` property
- Loading custom fonts (`Plus Jakarta Sans`) via `google_fonts` package

### Handling Real-World Layout Problems
- Fixed overflow issues on narrow screens by replacing `Row` → `Wrap` for payment badges
- Handled multi-line text layout for "Pay at Partner / Cash at Restaurant" option
- Avoided `withOpacity()` deprecation — used `withValues(alpha:)` instead

### Figma to Flutter Workflow
- Reading CSS values from Figma and converting them to Flutter properties
- Understanding how `padding`, `border-radius`, `box-shadow` map to Flutter `BoxDecoration`
- Matching pixel-accurate spacing using `EdgeInsets` and `SizedBox`

---

## 📸 Screen Sections

| Section | Description |
|---|---|
| 🏷️ Header | App logo + wishlist, notification, profile icons |
| ⬅️ Navigation | Back button + page title + 10-min countdown subtitle |
| 👤 Contact Details | User info card with edit option |
| 💳 Payment Method | Selectable cards — Pay at Restaurant vs Cashfree |
| ℹ️ Important Info | Policy bullet points |
| 📋 Booking Summary | Restaurant info, date/time/guests, price breakdown |
| 💰 Sticky Footer | Total amount + Confirm Booking CTA |

---

## 🗂 Project Structure

```
LMD_assignment/
├── lib/
│   └── main.dart          # All UI — single file (learning focus)
├── android/
├── ios/
├── test/
├── pubspec.yaml
└── README.md
```

> Kept everything in one file intentionally to focus on learning widget structure.
> In a production app, this would be split into `lib/pages/`, `lib/widgets/`, `lib/theme/`.

---

## 🔧 Tech Stack

| Tool | Purpose |
|---|---|
| Flutter | UI framework |
| Dart | Language |
| `google_fonts` | Plus Jakarta Sans font |
| Material 3 | Design system base |

---

## 🚀 Run It Locally

```bash
# Clone
git clone https://github.com/3107Alok/LMD_assignment.git
cd LMD_assignment

# Get packages
flutter pub get

# Run on device / emulator
flutter run

# Run on Chrome
flutter run -d chrome
```

**Requirements:** Flutter SDK `^3.11.0`

---

## 🔍 Key Code Patterns

### Centralized Color Tokens
```dart
class AppColors {
  static const pink = Color(0xFFE91E63);    // Primary CTA
  static const textDark = Color(0xFF111827); // Headings
  static const bg = Color(0xFFF7F9FC);       // Page background
  // ...
}
```

### Custom Font Helper
```dart
TextStyle pjs({
  required double size,
  required FontWeight weight,
  required Color color,
  double? height,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height, // line-height ÷ font-size
  );
}
```

### Simple State for Payment Toggle
```dart
String _selectedMethod = 'restaurant'; // 'restaurant' | 'online'

// Passed as callback to child widget
_PaymentMethodCard(
  selected: _selectedMethod,
  onChanged: (v) => setState(() => _selectedMethod = v),
)
```

---

## ✅ Code Quality

- `flutter analyze` → **No issues found**
- All colors via `AppColors` tokens — zero raw hex in widget code
- `Wrap` used for payment badges (overflow-safe on small screens)

---

*This project was built as an assignment to practice translating Figma designs into Flutter. All booking data (name, price, date) is hardcoded for UI demonstration purposes.*
