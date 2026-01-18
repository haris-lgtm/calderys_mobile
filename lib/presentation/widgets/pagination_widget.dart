import 'package:calderys_warehouse_mobile/data/models/good_receipt/good_receipt_response.dart';
import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:calderys_warehouse_mobile/presentation/pages/view_report/view_report_provider.dart';
import 'package:flutter/material.dart';

class PaginationBar extends StatelessWidget {
  final Meta meta;
  final GoodsReceiptNotifier notifier;

  const PaginationBar({super.key, required this.meta, required this.notifier});

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    final pages = isPortrait ? [meta.currentPage] : _calculatePages(current: meta.currentPage, last: meta.lastPage);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // PREV
        ElevatedButton(
          onPressed: meta.currentPage > 1 ? () => notifier.changePage(meta.currentPage - 1) : null,
          child: Text("Prev", style: TextStyle(color: AppColors.primaryColor)),
        ),

        const SizedBox(width: 8),

        // PAGE NUMBERS
        for (final page in pages)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(backgroundColor: meta.currentPage == page ? AppColors.secondaryColor.withValues(alpha: 0.8) : null),
              onPressed: () => notifier.changePage(page),
              child: Text('$page', style: TextStyle(color: meta.currentPage == page ? Colors.white : Colors.black)),
            ),
          ),

        const SizedBox(width: 8),

        // NEXT
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryColor),
          onPressed: meta.currentPage < meta.lastPage ? () => notifier.changePage(meta.currentPage + 1) : null,
          child: Text("Next", style: TextStyle(color: AppColors.white)),
        ),
      ],
    );
  }

  /// Maksimal 5 page, current di tengah jika memungkinkan
  List<int> _calculatePages({required int current, required int last}) {
    const maxPages = 5;

    if (last <= maxPages) {
      return List.generate(last, (i) => i + 1);
    }

    int start = current - 2;
    int end = current + 2;

    if (start < 1) {
      start = 1;
      end = maxPages;
    }

    if (end > last) {
      end = last;
      start = last - maxPages + 1;
    }

    return List.generate(end - start + 1, (i) => start + i);
  }
}
