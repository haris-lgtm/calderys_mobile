import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:calderys_warehouse_mobile/presentation/providers/module_provider.dart';
import 'package:calderys_warehouse_mobile/presentation/widgets/report_widget.dart';
import 'package:flutter/material.dart';

class CreateLaporanPage extends StatefulWidget {
  const CreateLaporanPage({super.key});

  @override
  State<CreateLaporanPage> createState() => _CreateLaporanPageState();
}

class _CreateLaporanPageState extends State<CreateLaporanPage> {
  String? selectedModule = "Goods Receipt";
  String? selectedUom;
  String? selectedGudang;
  String? selectedWO;

  final TextEditingController skuController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  bool showError = false;

  final List<Map<String, dynamic>> woItems = [
    {"name": "Nama Item A", "sku": "SKU-001", "qtyNeed": 100, "qtyNow": 0},
    {"name": "Nama Item B", "sku": "SKU-002", "qtyNeed": 50, "qtyNow": 10},
    {"name": "Nama Item C", "sku": "SKU-003", "qtyNeed": 200, "qtyNow": 80},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, title: const Text("CREATE LAPORAN")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            const SizedBox(height: 30),

            buildLabel("Pilih List Module"),
            buildDropdown(value: selectedModule, items: modules, onChanged: (v) => setState(() => selectedModule = v)),
            const SizedBox(height: 20),
            // ------------------------
            selectedModuleBody(),
            // ------------------------
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget selectedModuleBody() {
    switch (selectedModule) {
      case "Goods Receipt":
        return buildGoodReceiptBody();
      case "Outbound":
        return selectedWorkingOrder();
      default:
        return Container();
    }
  }

  Widget selectedWorkingOrder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildLabel("Pilih WO"),
        buildDropdown(
          value: selectedWO,
          items: const ["WO001", "WO002"],
          onChanged: (v) {
            setState(() {
              selectedWO = v;
            });
          },
        ),

        const SizedBox(height: 16),

        if (selectedWO != null)
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: woItems.length,
            itemBuilder: (context, index) {
              return Padding(padding: const EdgeInsets.only(bottom: 10), child: buildWOCard(woItems[index]));
            },
          ),
        OutlinedButton(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.green,
            minimumSize: const Size.fromHeight(40),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onPressed: () {},
          child: const Text("Save as Draft"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onPressed: () {},
          child: const Text("Submit"),
        ),
      ],
    );
  }

  Widget buildGoodReceiptBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildLabel("Tanggal Penerimaan"),
        buildInputField(skuController),
        const SizedBox(height: 20),
        buildLabel("Item"),
        buildInputField(qtyController, isNumber: true),
        const SizedBox(height: 20),
        buildLabel("Warehouse"),
        buildDropdown(value: selectedGudang, items: const ["Gudang A", "Gudang B", "Gudang C"], onChanged: (v) => setState(() => selectedGudang = v)),
        const SizedBox(height: 20),
        buildLabel("Qty"),
        buildInputField(qtyController, isNumber: true),
        const SizedBox(height: 20),
        buildLabel("Unit"),
        buildDropdown(value: selectedUom, items: const ["Kg", "Pcs", "Box", "Liter"], onChanged: (v) => setState(() => selectedUom = v)),
        const SizedBox(height: 20),
        buildLabel("Bin / Rak"),
        buildDropdown(value: selectedUom, items: const ["Kg", "Pcs", "Box", "Liter"], onChanged: (v) => setState(() => selectedUom = v)),
        // const SizedBox(height: 20),
        // buildLabel("Deskripsi"),
        // buildInputField(descController, maxLines: 3),
        // if (showError) ...[
        //   const SizedBox(height: 8),
        //   const Text("Harap isi semua kolom yang tersedia.", style: TextStyle(color: Colors.red, fontSize: 13)),
        // ],
        const SizedBox(height: 36),
        Row(
          children: [
            // Tombol Kembali
            Expanded(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  "Kembali",
                  style: TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Tombol Submit
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  if (selectedModule == null ||
                      skuController.text.isEmpty ||
                      qtyController.text.isEmpty ||
                      selectedUom == null ||
                      selectedGudang == null ||
                      descController.text.isEmpty) {
                    setState(() => showError = true);
                    return;
                  }

                  setState(() => showError = false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 6),
                    Text(
                      "Submit",
                      style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
