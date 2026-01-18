import 'package:flutter/material.dart';

class ReportDetailPage extends StatelessWidget {
  final String itemName;
  final String noTr;
  final String tanggal;
  final String kodeItem;
  final String qty;
  final String uom;
  final String deskripsi;

  const ReportDetailPage({
    super.key,
    required this.noTr,
    required this.tanggal,
    required this.kodeItem,
    required this.qty,
    required this.uom,
    required this.deskripsi,
    required this.itemName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("Detail Report"), elevation: 0, backgroundColor: Colors.white),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Report Goods Receipt", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text("Detail transaksi penerimaan barang", style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 20),
            Card(
              color: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _rowDetail("Nama Item", itemName),
                    _rowDetail("Tanggal Dibuat", tanggal),
                    _rowDetail("No. SKU", kodeItem),
                    _rowDetail("Nama SKU", kodeItem),
                    _rowDetail("Quantity", "$qty $uom"),
                    _rowDetail("Lokasi", 'Gudang A1'),
                    _rowDetail("Deskripsi", 'lorem ipsum dolor sit amet, consectetur adipiscing elit.'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _downloadReport(context),
                icon: Icon(Icons.download_rounded, color: Colors.white),
                label: Text(
                  "Download Report",
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 130, child: Text(label)),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  void _downloadReport(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sedang menyiapkan file report...")));

    await Future.delayed(const Duration(seconds: 2));

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Report berhasil diunduh!")));
  }
}
