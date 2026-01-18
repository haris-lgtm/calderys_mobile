import 'package:calderys_warehouse_mobile/presentation/pages/view_report/report_detail_page.dart';
import 'package:flutter/material.dart';

class ReportCards extends StatelessWidget {
  final String itemName;
  final String noTr;
  final String tanggalDibuat;
  final String kodeItem;
  final String qty;
  final String uom;
  final String deskripsi;

  const ReportCards({
    super.key,
    required this.itemName,
    required this.noTr,
    required this.tanggalDibuat,
    required this.kodeItem,
    required this.qty,
    required this.uom,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ReportDetailPage(
              noTr: noTr,
              tanggal: tanggalDibuat,
              kodeItem: kodeItem,
              qty: qty,
              uom: uom,
              deskripsi: deskripsi,
              itemName: itemName,
            ),
          ),
        );
      },
      child: Card(
        color: Colors.white,
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      itemName,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)),
                    child: Text(
                      'Good Receipt',
                      style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _buildDetailRow("No Trans", noTr),
              _buildDetailRow("SKU", kodeItem),
              _buildDetailRow("Qty", "$qty $uom"),
              _buildDetailRow("Tanggal", tanggalDibuat),
              // _buildDetailRow("Deskripsi", deskripsi),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 90, child: Text(label)),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
