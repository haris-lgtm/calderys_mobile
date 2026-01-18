import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:flutter/material.dart';

Widget buildLabel(String label) {
  return Text(
    label,
    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black87),
  );
}

Widget buildInputField(TextEditingController c, {bool isNumber = false, int maxLines = 1}) {
  return Padding(
    padding: const EdgeInsets.only(top: 8),
    child: TextField(
      controller: c,
      maxLines: maxLines,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}

Widget buildDropdown({required String? value, required List<String> items, required ValueChanged<String?> onChanged}) {
  final safeValue = (value != null && items.contains(value)) ? value : null;

  return Padding(
    padding: const EdgeInsets.only(top: 8),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down),
          value: safeValue,
          hint: const Text("Pilih"),
          items: items.toSet().map((e) => DropdownMenuItem<String>(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    ),
  );
}

Widget buildWOCard(Map<String, dynamic> item) {
  return LayoutBuilder(
    builder: (context, constraints) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            /// TITLE
            Text(item["name"], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
            Divider(color: Colors.grey[300]),
            const SizedBox(height: 10),

            /// INFO
            Text("Kode SKU : ${item["sku"]}", style: TextStyle(fontSize: 16)),
            Text("Qty kebutuhan : ${item["qtyNeed"]}", style: TextStyle(fontSize: 16)),
            Text("Qty sekarang : ${item["qtyNow"]}", style: TextStyle(fontSize: 16)),

            const SizedBox(height: 8),

            /// HINT
            Text(
              "Hint = letak WH, BIN ******",
              style: const TextStyle(color: Colors.green, fontStyle: FontStyle.italic),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 30),
            // _actionButton("Scan"),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(40),
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onPressed: () {},
              child: const Text("Scan"),
            ),
            // OutlinedButton(
            //   style: OutlinedButton.styleFrom(
            //     foregroundColor: AppColors.primaryColor,
            //     minimumSize: const Size.fromHeight(40),
            //     textStyle: const TextStyle(fontWeight: FontWeight.bold),
            //   ),
            //   onPressed: () {},
            //   child: const Text("Scan"),
            // ),
          ],
        ),
      );
    },
  );
}

Widget _actionButton(String label) {
  return ConstrainedBox(
    constraints: const BoxConstraints(minWidth: 90),
    child: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    ),
  );
}
