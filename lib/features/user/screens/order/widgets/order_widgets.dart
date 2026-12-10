
import 'package:flutter/material.dart';

// ================= COLORS =================

const Color orderBrown = Color(0xFF8B5E43);
const Color orderDark = Color(0xFF493629);
const Color orderCream = Color(0xFFF7F3EA);
const Color orderSidebar = Color(0xFFE9DFD1);
const Color orderBorder = Color(0xFFE5DED3);


// ================= ORDER SHELL =================

class OrderShell extends StatelessWidget {
  final String title;
  final Widget child;

  const OrderShell({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: orderCream,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 760;

            return Column(
              children: [
                // TOP HEADER
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                  ),
                  color: orderSidebar,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.checkroom_outlined,
                        color: orderDark,
                        size: 30,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'Poshak',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: orderDark,
                        ),
                      ),
                      const Spacer(),

                      if (wide)
                        SizedBox(
                          width: 350,
                          height: 38,
                          child: TextField(
                            decoration: InputDecoration(
                              hintText:
                                  'Search for clothes, brands, etc...',
                              prefixIcon: const Icon(
                                Icons.search,
                                size: 18,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: EdgeInsets.zero,
                              border: OutlineInputBorder(
                                borderRadius:
                                    BorderRadius.circular(22),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),

                      const Spacer(),
                      const Icon(
                        Icons.notifications_none,
                        color: orderDark,
                      ),
                      const SizedBox(width: 16),
                      const CircleAvatar(
                        radius: 16,
                        backgroundColor: orderBrown,
                        child: Text(
                          'S',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),

                // MAIN BODY
                Expanded(
                  child: Row(
                    children: [
                      if (wide)
                        Container(
                          width: 170,
                          color: orderSidebar,
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: const [
                              _NavItem(
                                icon: Icons.home_outlined,
                                label: 'Home',
                              ),
                              _NavItem(
                                icon: Icons.shopping_bag_outlined,
                                label: 'Cart',
                                selected: true,
                              ),
                              _NavItem(
                                icon: Icons.favorite_border,
                                label: 'Wishlist',
                              ),
                              _NavItem(
                                icon: Icons.person_outline,
                                label: 'Profile',
                              ),
                            ],
                          ),
                        ),

                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxWidth: 850,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(
                                wide ? 24 : 14,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.stretch,
                                children: [
                                  OrderHeader(title: title),
                                  Expanded(child: child),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


// ================= NAVIGATION ITEM =================

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;

  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: selected ? orderBrown : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: selected ? Colors.white : orderDark,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : orderDark,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}


// ================= SCREEN HEADER =================

class OrderHeader extends StatelessWidget {
  final String title;

  const OrderHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: orderDark,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: orderDark,
          ),
        ),
      ],
    );
  }
}


// ================= ORDER PANEL =================

class OrderPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const OrderPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F3),
        border: Border.all(color: orderBorder),
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}


// ================= SECTION HEADING =================

class SectionHeading extends StatelessWidget {
  final int number;
  final String title;

  const SectionHeading({
    super.key,
    required this.number,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 11,
          backgroundColor: orderBrown,
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: orderDark,
          ),
        ),
      ],
    );
  }
}


// ================= ORDER BUTTON =================

class OrderButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OrderButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: orderBrown,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward, size: 18),
          ],
        ),
      ),
    );
  }
}


// ================= INPUT DECORATION =================

InputDecoration orderInput(String hint) {
  return InputDecoration(
    hintText: hint,
    isDense: true,
    filled: true,
    fillColor: const Color(0xFFFCFAF6),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 13,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: orderBorder),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: orderBorder),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: orderBrown),
    ),
  );
}


// ================= PRICE LINE =================

class PriceLine extends StatelessWidget {
  final String label;
  final String amount;
  final bool bold;

  const PriceLine({
    super.key,
    required this.label,
    required this.amount,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: orderDark,
              fontWeight: bold
                  ? FontWeight.w800
                  : FontWeight.normal,
            ),
          ),
          const Spacer(),
          Text(
            amount,
            style: TextStyle(
              color: orderDark,
              fontWeight: bold
                  ? FontWeight.w800
                  : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
