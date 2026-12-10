
import 'package:flutter/material.dart';
import 'order_widgets.dart';

class ShippingAddressForm extends StatefulWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;

  final String? selectedProvince;
  final String? selectedDistrict;
  final String? selectedMunicipality;

  final ValueChanged<String?> onProvinceChanged;
  final ValueChanged<String?> onDistrictChanged;
  final ValueChanged<String?> onMunicipalityChanged;

  const ShippingAddressForm({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.addressController,
    required this.selectedProvince,
    required this.selectedDistrict,
    required this.selectedMunicipality,
    required this.onProvinceChanged,
    required this.onDistrictChanged,
    required this.onMunicipalityChanged,
  });

  @override
  State<ShippingAddressForm> createState() =>
      _ShippingAddressFormState();
}

class _ShippingAddressFormState
    extends State<ShippingAddressForm> {
  final List<String> provinces = [
    'Koshi Province',
    'Madhesh Province',
    'Bagmati Province',
    'Gandaki Province',
    'Lumbini Province',
    'Karnali Province',
    'Sudurpashchim Province',
  ];

  final Map<String, List<String>> districts = {
    'Koshi Province': [
      'Morang',
      'Jhapa',
      'Sunsari',
      'Ilam',
      'Dhankuta',
    ],
    'Madhesh Province': [
      'Dhanusha',
      'Parsa',
      'Bara',
      'Rautahat',
      'Sarlahi',
    ],
    'Bagmati Province': [
      'Kathmandu',
      'Lalitpur',
      'Bhaktapur',
      'Chitwan',
      'Makwanpur',
    ],
    'Gandaki Province': [
      'Kaski',
      'Gorkha',
      'Lamjung',
      'Syangja',
      'Tanahun',
    ],
    'Lumbini Province': [
      'Rupandehi',
      'Banke',
      'Dang',
      'Palpa',
      'Kapilvastu',
    ],
    'Karnali Province': [
      'Surkhet',
      'Dailekh',
      'Jumla',
      'Kalikot',
      'Mugu',
    ],
    'Sudurpashchim Province': [
      'Kailali',
      'Kanchanpur',
      'Dadeldhura',
      'Doti',
      'Bajura',
    ],
  };

  final List<String> municipalities = [
    'Metropolitan City',
    'Sub-Metropolitan City',
    'Municipality',
    'Rural Municipality',
  ];

  Widget buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: orderDark,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: orderBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: orderBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: orderBrown),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDropdown({
    required String label,
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: orderDark,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: orderBorder),
            ),
          ),
          hint: Text(hint),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final districtList = districts[widget.selectedProvince] ?? [];

    return OrderPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            number:1,
            title: 'Shipping Address',
          ),
          const SizedBox(height: 20),

          buildTextField(
            label: 'Full Name',
            hint: 'Enter your full name',
            controller: widget.nameController,
          ),

          const SizedBox(height: 16),

          buildTextField(
            label: 'Phone Number',
            hint: 'Enter your phone number',
            controller: widget.phoneController,
            keyboardType: TextInputType.phone,
          ),

          const SizedBox(height: 16),

          buildDropdown(
            label: 'Province',
            hint: 'Select Province',
            value: widget.selectedProvince,
            items: provinces,
            onChanged: widget.onProvinceChanged,
          ),

          const SizedBox(height: 16),

          buildDropdown(
            label: 'District',
            hint: 'Select District',
            value: widget.selectedDistrict,
            items: districtList,
            onChanged: widget.onDistrictChanged,
          ),

          const SizedBox(height: 16),

          buildDropdown(
            label: 'Municipality Type',
            hint: 'Select Municipality Type',
            value: widget.selectedMunicipality,
            items: municipalities,
            onChanged: widget.onMunicipalityChanged,
          ),

          const SizedBox(height: 16),

          buildTextField(
            label: 'Full Address',
            hint: 'Ward, Street, House number...',
            controller: widget.addressController,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}
