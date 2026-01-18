import 'package:calderys_warehouse_mobile/presentation/pages/view_report/view_report_provider.dart';
import 'package:calderys_warehouse_mobile/presentation/providers/module_provider.dart';
import 'package:calderys_warehouse_mobile/presentation/widgets/cards_report.dart';
import 'package:calderys_warehouse_mobile/presentation/widgets/pagination_widget.dart';
import 'package:calderys_warehouse_mobile/presentation/widgets/report_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ViewLaporanPage extends ConsumerWidget {
  const ViewLaporanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedModule = ref.watch(selectedModuleProvider);

    final state = ref.watch(goodsReceiptProvider);
    final notifier = ref.read(goodsReceiptProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text("View Laporan"), backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text("Pilih List Module", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
              const SizedBox(height: 6),

              buildDropdown(
                value: selectedModule,
                items: modules,
                onChanged: (value) {
                  ref.read(selectedModuleProvider.notifier).state = value;
                },
              ),

              const SizedBox(height: 20),

              state.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Error: $e'),
                data: (response) => Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: response.data.length,
                      itemBuilder: (_, i) => ReportCards(
                        itemName: response.data[i].itemName,
                        noTr: response.data[i].receiptNumber,
                        tanggalDibuat: response.data[i].createdAt.toString(),
                        kodeItem: response.data[i].itemCode,
                        qty: response.data[i].qty.toString(),
                        uom: response.data[i].unitName,
                        deskripsi: response.data[i].bin.warehouse.description,
                      ),
                    ),

                    PaginationBar(meta: response.meta, notifier: notifier),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
