
import 'package:flutter/material.dart';

import 'widgets/order_widgets.dart';
import 'payment_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() =>
      _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {

  // FORM CONTROLLERS

  final TextEditingController nameController =
      TextEditingController(text: 'Samrina');

  final TextEditingController phoneController =
      TextEditingController(text: '9801234567');

  final TextEditingController addressController =
      TextEditingController(text: 'Ward 3, Lazimpat');


  // DROPDOWN VALUES

  String province = 'Bagmati Province';
  String district = 'Kathmandu';
  String municipality = 'Kathmandu Metropolitan City';


  // PRODUCT DUMMY DATA

  final List<Map<String, dynamic>> products = [
    {
      'name': "Women's Summer Sleeveless Dress",
      'color': 'White',
      'size': 'M',
      'price': 1500,
      'quantity': 1,
      'emoji': '👗',
    },
    {
      'name': 'Casual Shirt',
      'color': 'Black',
      'size': 'L',
      'price': 1200,
      'quantity': 2,
      'emoji': '👕',
    },
  ];

  int get subtotal {
    return products.fold(
      0,
      (sum, item) =>
          sum + (item['price'] as int) *
              (item['quantity'] as int),
    );
  }

  final int shipping = 100;

  int get grandTotal => subtotal + shipping;


  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }


  // TEXT FIELD

  Widget buildTextField(
    String label,
    TextEditingController controller,
    String hint,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label *',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: orderDark,
          ),
        ),

        const SizedBox(height: 6),

        TextField(
          controller: controller,
          decoration: orderInput(hint),
        ),
      ],
    );
  }


  // DROPDOWN FIELD

  Widget buildDropdown(
    String label,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label *',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: orderDark,
          ),
        ),

        const SizedBox(height: 6),

        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: orderInput('Select $label'),

          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
            );
          }).toList(),

          onChanged: onChanged,
        ),
      ],
    );
  }


  // SHIPPING ADDRESS SECTION

  Widget shippingAddressSection() {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            number: 1,
            title: 'Shipping Address',
          ),

          const SizedBox(height: 15),

          buildTextField(
            'Full Name',
            nameController,
            'Enter your full name',
          ),

          const SizedBox(height: 12),

          buildTextField(
            'Phone Number',
            phoneController,
            'e.g. 9801234567',
          ),

          const SizedBox(height: 12),

          // PROVINCE AND DISTRICT

          LayoutBuilder(
            builder: (context, constraints) {
              final width =
                  (constraints.maxWidth - 12) / 2;

              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: width,
                    child: buildDropdown(
                      'Province',
                      province,
                      [
                        'Bagmati Province',
                        'Gandaki Province',
                        'Koshi Province',
                        'Lumbini Province',
                        'Karnali Province',
                        'Sudurpashchim Province',
                        'Madhesh Province',
                      ],
                      (value) {
                        setState(() {
                          province = value!;
                        });
                      },
                    ),
                  ),

                  SizedBox(
                    width: width,
                    child: buildDropdown(
                      'District',
                      district,
                      [
                        'Kathmandu',
                        'Lalitpur',
                        'Bhaktapur',
                        'Kaski',
                        'Chitwan',
                      ],
                      (value) {
                        setState(() {
                          district = value!;
                        });
                      },
                    ),
                  ),

                  SizedBox(
                    width: width,
                    child: buildDropdown(
                      'Municipality',
                      municipality,
                      [
                        'Kathmandu Metropolitan City',
                        'Lalitpur Metropolitan City',
                        'Pokhara Metropolitan City',
                        'Bharatpur Metropolitan City',
                      ],
                      (value) {
                        setState(() {
                          municipality = value!;
                        });
                      },
                    ),
                  ),

                  SizedBox(
                    width: width,
                    child: buildTextField(
                      'Street Address',
                      addressController,
                      'House number, street, area',
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }


  // PRODUCT ROW

  Widget productRow(Map<String, dynamic> product) {
    final int total =
        product['price'] * product['quantity'];

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
        horizontal: 5,
      ),

      child: Row(
        children: [
          Text(
            product['emoji'],
            style: const TextStyle(fontSize: 27),
          ),

          const SizedBox(width: 10),

          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: orderDark,
                  ),
                ),

                Text(
                  '${product['color']} | ${product['size']}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              'Rs.${product['price']}',
              style: const TextStyle(fontSize: 10),
            ),
          ),

          Expanded(
            child: Text(
              '${product['quantity']}',
              style: const TextStyle(fontSize: 11),
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              'Rs.$total',
              style: const TextStyle(fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }


  // ORDER SUMMARY SECTION

  Widget orderSummarySection() {
    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            number: 2,
            title: 'Order Summary',
          ),

          const SizedBox(height: 15),

          // TABLE HEADER

          Container(
            color: orderSidebar,
            padding: const EdgeInsets.all(9),

            child: const Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    'Product',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Text(
                    'Price',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    'Qty',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Text(
                    'Total',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // PRODUCTS

          ...products.map((product) {
            return Column(
              children: [
                productRow(product),
                const Divider(color: orderBorder),
              ],
            );
          }),

          const SizedBox(height: 12),

          PriceLine(
            label: 'Subtotal',
            amount: 'Rs.$subtotal',
          ),

          PriceLine(
            label: 'Shipping',
            amount: 'Rs.$shipping',
          ),

          const Divider(color: orderBorder),

          PriceLine(
            label: 'Total',
            amount: 'Rs.$grandTotal',
            bold: true,
          ),

          const SizedBox(height: 15),

          // PAYMENT NAVIGATION

          OrderButton(
            label: 'Proceed to Payment',

            onPressed: () {
              if (nameController.text.trim().isEmpty ||
                  phoneController.text.trim().isEmpty ||
                  addressController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    duration: Duration(seconds: 3),
                    content: Text(
                      'Please fill all shipping details',
                    ),
                  ),
                );
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                       PaymentScreen(
                        totalAmount:grandTotal,
                      ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }


  // MAIN BUILD

  @override
  Widget build(BuildContext context) {
    return OrderShell(
      title: 'Checkout',

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,
          children: [
            shippingAddressSection(),

            const SizedBox(height: 15),

            orderSummarySection(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
