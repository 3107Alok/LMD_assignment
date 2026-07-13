import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ============================================================
/// Entry point
/// ============================================================
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Last Minutes Deal',
      debugShowCheckedModeBanner: false,
      home: PaymentPage(),
    );
  }
}

/// ============================================================
/// Payment Page — pixel-matched to Figma "Payment page" frame
/// Font: Plus Jakarta Sans  (google_fonts: ^6.2.1 in pubspec.yaml)
/// Frame: 390px width, bg gradient(#F7F9FC) on #FFFFFF
/// ============================================================

class AppColors {
  static const bg = Color(0xFFF7F9FC);
  static const white = Color(0xFFFFFFFF);
  static const pink = Color(0xFFE91E63);
  static const pinkBgLight = Color(0xFFFDF2F8);
  static const pinkBorderLight = Color(0xFFFCE7F3);
  static const black = Color(0xFF000000);
  static const textDark = Color(0xFF111827);
  static const textBody = Color(0xFF1F2937);
  static const textGrey = Color(0xFF4B5563);
  static const textGreyLight = Color(0xFF6B7280);
  static const textGreyLighter = Color(0xFF9CA3AF);
  static const borderLight = Color(0xFFF3F4F6);
  static const borderGrey = Color(0xFFE5E7EB);
  static const green = Color(0xFF16A34A);
  static const greenDark = Color(0xFF15803D);
  static const greenBg = Color(0xFFDCFCE7);
  static const greenBgLight = Color(0xFFF0FDF4);
  static const blue = Color(0xFF2563EB);
  static const blueBg = Color(0xFFEFF6FF);
  static const blueBorder = Color(0xFFDBEAFE);
}

/// Text style helper — mirrors Figma's font-size / line-height / weight / color
TextStyle pjs({
  required double size,
  required FontWeight weight,
  required Color color,
  double? height, // line-height ÷ font-size
  double? letterSpacing,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _selectedMethod = 'restaurant'; // 'restaurant' | 'online'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            // ---- Scrollable content ----
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 128 + 112.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _MainHeader(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 39, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _NavAndTitle(),
                        const SizedBox(height: 24),
                        _ContactDetailsCard(),
                        const SizedBox(height: 24),
                        _PaymentMethodCard(
                          selected: _selectedMethod,
                          onChanged: (v) => setState(() => _selectedMethod = v),
                        ),
                        const SizedBox(height: 24),
                        const _ImportantInfoCard(),
                        const SizedBox(height: 24),
                        const _BookingSummaryCard(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ---- Sticky bottom footer ----
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _StickyFooter(),
            ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================
/// MAIN HEADER — logo + 3 action icons
/// height 106, padding 39/16/12, bg white, border-bottom #F3F4F6
/// ============================================================
class _MainHeader extends StatelessWidget {
  const _MainHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.borderLight)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo: "Last" (black) / "Minutes" (pink) / "Deal." (black) — stacked
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Last',
                  style: pjs(size: 18, weight: FontWeight.w800, color: AppColors.black, height: 1, letterSpacing: -0.45)),
              Text('Minutes',
                  style: pjs(size: 18, weight: FontWeight.w800, color: AppColors.pink, height: 1, letterSpacing: -0.45)),
              Text('Deal.',
                  style: pjs(size: 18, weight: FontWeight.w800, color: AppColors.black, height: 1, letterSpacing: -0.45)),
            ],
          ),
          const Row(
            children: [
              Icon(Icons.favorite_border, size: 22, color: AppColors.textGrey),
              SizedBox(width: 16),
              Icon(Icons.notifications_none, size: 22, color: AppColors.textGrey),
              SizedBox(width: 16),
              Icon(Icons.person_outline, size: 22, color: AppColors.textGrey),
            ],
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// NAV BACK BUTTON + PAGE TITLE
/// ============================================================
class _NavAndTitle extends StatelessWidget {
  const _NavAndTitle();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_back, size: 16, color: AppColors.textBody),
              const SizedBox(width: 4),
              Text('Back to Buffet Details',
                  style: pjs(size: 14, weight: FontWeight.w600, color: AppColors.textBody, height: 20 / 14)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('Complete your booking',
            style: pjs(size: 24, weight: FontWeight.w700, color: AppColors.textDark, height: 32 / 24)),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            style: pjs(size: 14, weight: FontWeight.w400, color: AppColors.textGrey, height: 20 / 14),
            children: [
              const TextSpan(text: 'Almost there! Your table is reserved for '),
              TextSpan(
                text: '10:00 minutes',
                style: pjs(size: 14, weight: FontWeight.w700, color: AppColors.green, height: 20 / 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Common card wrapper — padding 20, bg white, border #F3F4F6, shadow, radius 8
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 2, offset: const Offset(0, 1)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [child]),
    );
  }
}

TextStyle _sectionHeading() =>
    pjs(size: 16, weight: FontWeight.w700, color: AppColors.black, height: 24 / 16);

/// ============================================================
/// SECTION 1 — Contact Details
/// ============================================================
class _ContactDetailsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('1. Contact Details', style: _sectionHeading()),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderLight),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(color: AppColors.borderLight, shape: BoxShape.circle),
                  child: const Icon(Icons.person_outline, size: 24, color: AppColors.textGreyLight),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Prateek Nagare',
                          style: pjs(size: 15, weight: FontWeight.w700, color: AppColors.textDark, height: 22 / 15)),
                      Text('+91 98765 43210',
                          style: pjs(size: 13, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 18 / 13)),
                      Text('prateeknagare@gmail.com',
                          style: pjs(size: 13, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 18 / 13)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text('Change',
                    style: pjs(size: 14, weight: FontWeight.w700, color: AppColors.pink, height: 20 / 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// SECTION 2 — Select Payment Method
/// ============================================================
class _PaymentMethodCard extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _PaymentMethodCard({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('2. Select Payment Method', style: _sectionHeading()),
          const SizedBox(height: 16),
          _restaurantOption(),
          const SizedBox(height: 16),
          _onlineOption(),
        ],
      ),
    );
  }

  Widget _restaurantOption() {
    return InkWell(
      onTap: () => onChanged('restaurant'),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.pinkBgLight,
          border: Border.all(color: AppColors.pink, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: icon + title
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Icon(Icons.payments_outlined, size: 22, color: AppColors.black),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Pay at Partner /\nCash at Restaurant',
                    style: pjs(size: 15, weight: FontWeight.w700, color: AppColors.textDark, height: 22 / 15),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            // Row 2: RECOMMENDED badge + radio
            Row(
              children: [
                const SizedBox(width: 30), // align under title
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration:
                      BoxDecoration(color: AppColors.greenBg, borderRadius: BorderRadius.circular(9999)),
                  child: Text('RECOMMENDED',
                      style:
                          pjs(size: 10, weight: FontWeight.w700, color: AppColors.greenDark, height: 15 / 10)),
                ),
                const Spacer(),
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.pink, shape: BoxShape.circle),
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            // Row 3: description
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                'You will pay the amount directly at the restaurant. No online payment needed.',
                style: pjs(size: 13, weight: FontWeight.w400, color: AppColors.textGrey, height: 19 / 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _onlineOption() {
    final bool isSelected = selected == 'online';
    return InkWell(
      onTap: () => onChanged('online'),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          border: Border.all(
              color: isSelected ? AppColors.pink : AppColors.borderGrey, width: isSelected ? 2 : 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.credit_card, size: 24, color: AppColors.black),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cashfree Payments',
                      style: pjs(size: 16, weight: FontWeight.w700, color: AppColors.textDark, height: 24 / 16)),
                  const SizedBox(height: 4),
                  Text('Pay securely online using UPI, Cards, Net Banking and more.',
                      style:
                          pjs(size: 12, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 16 / 12)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _paymentBadge('UPI'),
                      _paymentBadge('VISA'),
                      _paymentBadge('MC'),
                      _paymentBadge('RuPay'),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                            border: Border.all(color: AppColors.borderGrey),
                            borderRadius: BorderRadius.circular(6)),
                        child: Text('NET BANKING',
                            style: pjs(
                                size: 8, weight: FontWeight.w700, color: AppColors.textGreyLighter, height: 12 / 8)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.textGreyLight),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration:
          BoxDecoration(border: Border.all(color: AppColors.borderGrey), borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: pjs(size: 9, weight: FontWeight.w700, color: AppColors.textGreyLighter)),
    );
  }
}

/// ============================================================
/// SECTION 3 — Important Information
/// ============================================================
class _ImportantInfoCard extends StatelessWidget {
  const _ImportantInfoCard();

  @override
  Widget build(BuildContext context) {
    final itemStyle =
        pjs(size: 14, weight: FontWeight.w400, color: AppColors.textGrey, height: 23 / 14);
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('3. Important Information', style: _sectionHeading()),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('•', style: itemStyle),
              const SizedBox(width: 13),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: itemStyle,
                    children: [
                      const TextSpan(text: 'Your table will be held for '),
                      TextSpan(
                          text: '10:00 minutes',
                          style: itemStyle.copyWith(fontWeight: FontWeight.w700)),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _bulletItem(
              'In case of no-show, the restaurant may release the table.', itemStyle),
          const SizedBox(height: 12),
          _bulletItem(
              'For any queries, please contact the restaurant directly.', itemStyle),
        ],
      ),
    );
  }

  Widget _bulletItem(String text, TextStyle style) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•', style: style),
        const SizedBox(width: 13),
        Expanded(child: Text(text, style: style)),
      ],
    );
  }
}

/// ============================================================
/// BOOKING SUMMARY SIDEBAR (restaurant + specs + price + alerts)
/// ============================================================
class _BookingSummaryCard extends StatelessWidget {
  const _BookingSummaryCard();

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Booking Summary',
              style: pjs(size: 18, weight: FontWeight.w700, color: AppColors.black, height: 28 / 18)),
          const SizedBox(height: 16),
          _restaurantPreview(),
          const SizedBox(height: 16),
          _quickSpecs(),
          const SizedBox(height: 16),
          _priceDetails(),
          const SizedBox(height: 16),
          _savingsAlert(),
          const SizedBox(height: 16),
          _timerNote(),
          // no trailing SizedBox — card padding handles bottom spacing
        ],
      ),
    );
  }

  Widget _restaurantPreview() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
              width: 96,
              height: 80,
              color: AppColors.bg,
              child: const Icon(Icons.restaurant, color: AppColors.textGreyLight)),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Absolute Barbecues',
                  style: pjs(size: 16, weight: FontWeight.w700, color: AppColors.textDark, height: 20 / 16)),
              const SizedBox(height: 4),
              Text('Baner, Pune, Maharashtra',
                  style:
                      pjs(size: 12, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 16 / 12)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration:
                    BoxDecoration(color: AppColors.blueBg, borderRadius: BorderRadius.circular(4)),
                child: Text('Buffet',
                    style: pjs(size: 10, weight: FontWeight.w700, color: AppColors.blue, height: 15 / 10)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _quickSpecs() {
    return Container(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.borderLight))),
      child: Column(
        children: [
          _specRow(Icons.calendar_today_outlined, 'Date', 'Today, May 27, 2025'),
          const SizedBox(height: 16),
          _specRow(Icons.access_time, 'Time', 'Any Time'),
          const SizedBox(height: 16),
          _specRow(Icons.people_outline, 'People', '2 Adults'),
          const SizedBox(height: 16),
          _specRow(Icons.restaurant_menu, 'Meal Type', 'Lunch'),
        ],
      ),
    );
  }

  Widget _specRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textGreyLighter),
        const SizedBox(width: 12),
        Expanded(
          child: Text(label,
              style: pjs(size: 14, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 20 / 14)),
        ),
        Text(value,
            style: pjs(size: 14, weight: FontWeight.w700, color: AppColors.textDark, height: 20 / 14)),
      ],
    );
  }

  Widget _priceDetails() {
    final labelStyle =
        pjs(size: 14, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 20 / 14);
    final valueStyle =
        pjs(size: 14, weight: FontWeight.w500, color: AppColors.black, height: 20 / 14);
    final valueGreen =
        pjs(size: 14, weight: FontWeight.w500, color: AppColors.green, height: 20 / 14);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Price Details',
            style: pjs(size: 14, weight: FontWeight.w700, color: AppColors.textDark, height: 20 / 14)),
        const SizedBox(height: 12),
        _priceRow('Price (2 x ₹649)', '₹1,298', labelStyle, valueStyle),
        const SizedBox(height: 12),
        _priceRow('Discount (50%)', '- ₹649', labelStyle, valueGreen),
        const SizedBox(height: 12),
        _priceRow('Offer Discount (LMD30)', '- ₹195', labelStyle, valueGreen),
        Container(
          padding: const EdgeInsets.only(top: 12, bottom: 12),
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.borderLight))),
          child: _priceRow(
            'Taxes & Fees',
            '+ ₹91',
            pjs(size: 14, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 20 / 14),
            pjs(size: 14, weight: FontWeight.w500, color: AppColors.black, height: 20 / 14),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Total Amount',
                style:
                    pjs(size: 18, weight: FontWeight.w700, color: AppColors.textDark, height: 28 / 18)),
            Text('₹545',
                style: pjs(size: 24, weight: FontWeight.w900, color: AppColors.textDark, height: 32 / 24)),
          ],
        ),
      ],
    );
  }

  Widget _priceRow(String label, String value, TextStyle labelStyle, TextStyle valueStyle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(value, style: valueStyle),
      ],
    );
  }

  Widget _savingsAlert() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.pinkBgLight,
        border: Border.all(color: AppColors.pinkBorderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(color: AppColors.pink, shape: BoxShape.circle),
            child: const Icon(Icons.card_giftcard, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'You are saving ₹844 on this booking!',
              style: pjs(size: 12, weight: FontWeight.w700, color: AppColors.pink, height: 16 / 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timerNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blueBg,
        border: Border.all(color: AppColors.blueBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.access_time_filled, size: 26, color: AppColors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Table will be held for 10:00 minutes. Complete payment before the time expires.',
              style: pjs(size: 11, weight: FontWeight.w700, color: AppColors.blue, height: 16 / 11),
            ),
          ),
        ],
      ),
    );
  }
}

/// ============================================================
/// STICKY BOTTOM FOOTER
/// height 112.5, bg white, border-top #F3F4F6, shadow above
/// ============================================================
class _StickyFooter extends StatelessWidget {
  const _StickyFooter();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 13, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: const Border(top: BorderSide(color: AppColors.borderLight)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05), blurRadius: 6, offset: const Offset(0, -4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: total amount + savings badge
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('TOTAL AMOUNT',
                  style: pjs(
                      size: 10,
                      weight: FontWeight.w700,
                      color: AppColors.textGreyLight,
                      height: 1,
                      letterSpacing: 0.2)),
              const SizedBox(height: 4),
              Text('₹545',
                  style: pjs(size: 24, weight: FontWeight.w900, color: AppColors.textDark, height: 1)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration:
                    BoxDecoration(color: AppColors.greenBgLight, borderRadius: BorderRadius.circular(4)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check, size: 10, color: AppColors.greenDark),
                    const SizedBox(width: 4),
                    Text('Saving ₹844',
                        style: pjs(size: 9, weight: FontWeight.w700, color: AppColors.greenDark, height: 14 / 9)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(width: 21),
          // Right: confirm button + secure note
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () => _confirmBooking(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.pink,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text('Confirm Booking',
                        style: pjs(size: 18, weight: FontWeight.w700, color: Colors.white, height: 28 / 18)),
                  ),
                ),
                const SizedBox(height: 7.5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.lock_outline, size: 12, color: AppColors.textGreyLight),
                    const SizedBox(width: 4),
                    Text('100% Secure. Your data is safe with us.',
                        style: pjs(
                            size: 10, weight: FontWeight.w400, color: AppColors.textGreyLight, height: 15 / 10)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmBooking(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Booking Confirmed'),
        content: const Text('Your booking has been placed successfully.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
        ],
      ),
    );
  }
}