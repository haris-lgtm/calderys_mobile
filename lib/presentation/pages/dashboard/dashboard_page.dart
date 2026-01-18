import 'package:calderys_warehouse_mobile/core/storage/auth_manager.dart';
import 'package:calderys_warehouse_mobile/material/app_color.dart';
import 'package:calderys_warehouse_mobile/presentation/pages/create_report/create_report_page.dart';
import 'package:calderys_warehouse_mobile/presentation/pages/view_report/view_report_page.dart';
import 'package:calderys_warehouse_mobile/presentation/widgets/cards_report.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final List<Map<String, dynamic>> allData = [
    {"noTr": "X-3871", "tgl": "22/03/2025 15:05:30", "code": "5112", "qty": "100", "uom": "Kg", "desc": "Semen"},
    {"noTr": "T-6142", "tgl": "19/04/2025 21:00:50", "code": "511212112", "qty": "100", "uom": "Kg", "desc": "Aluminium"},
    {"noTr": "TRX-9537", "tgl": "17/05/2025 09:55:20", "code": "49218", "qty": "155", "uom": "Kg", "desc": "Besi Lunak"},
    {"noTr": "TX-7284", "tgl": "15/06/2025 13:00:00", "code": "21569", "qty": "500", "uom": "Kg", "desc": "Baja Hitam"},
    {"noTr": "TX-93847", "tgl": "09/07/2025 16:33:25", "code": "83724", "qty": "150", "uom": "Pcs", "desc": "Batu Bata"},
  ];

  DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;
            final isLandscape = screenWidth > screenHeight;

            return Padding(
              padding: EdgeInsets.all(isLandscape ? 16.0 : 24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const HeaderWidget(),
                    SizedBox(height: isLandscape ? 24.0 : 32.0),
                    const Text(
                      'Dashboard Operator',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.secondaryColor),
                    ),
                    SizedBox(height: isLandscape ? 16.0 : 20.0),
                    _buildResponsiveGrid(context, isLandscape, screenWidth),
                    SizedBox(height: isLandscape ? 16.0 : 20.0),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildResponsiveGrid(BuildContext context, bool isLandscape, double screenWidth) {
    final cardSize = _calculateCardSize(isLandscape, screenWidth);
    final spacing = _calculateSpacing(isLandscape, screenWidth);

    return Wrap(
      alignment: WrapAlignment.start,
      spacing: spacing.horizontal,
      runSpacing: spacing.vertical,
      children: <Widget>[
        // Card 1
        SizedBox(
          width: cardSize.width,
          height: cardSize.height,
          child: ActionCard(
            icon: Icons.edit_note,
            label: 'BUAT LAPORAN',
            onTap: () {
              Navigator.push(context, (MaterialPageRoute(builder: (context) => CreateLaporanPage())));
            },
          ),
        ),

        // Card 2
        SizedBox(
          width: cardSize.width,
          height: cardSize.height,
          child: ActionCard(
            icon: Icons.folder_open,
            label: 'LIHAT LAPORAN',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ViewLaporanPage()));
            },
          ),
        ),
        SizedBox(height: isLandscape ? 16.0 : 20.0),

        Container(
          alignment: Alignment.centerLeft,
          child: const Text(
            'Recent Reports',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.secondaryColor),
          ),
        ),

        ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ReportCards(
              noTr: allData[index]["noTr"],
              tanggalDibuat: allData[index]["tgl"],
              kodeItem: allData[index]["code"],
              qty: allData[index]["qty"],
              uom: allData[index]["uom"],
              deskripsi: allData[index]["desc"],
              itemName: 'test',
            );
          },
        ),
      ],
    );
  }

  Size _calculateCardSize(bool isLandscape, double screenWidth) {
    if (isLandscape) {
      final cardWidth = screenWidth * 0.22;
      return Size(cardWidth, cardWidth);
    } else {
      final cardWidth = screenWidth * 0.4;
      return Size(cardWidth, cardWidth);
    }
  }

  _Spacing _calculateSpacing(bool isLandscape, double screenWidth) {
    if (isLandscape) {
      return _Spacing(horizontal: 20.0, vertical: 16.0);
    } else {
      return _Spacing(horizontal: screenWidth * 0.05, vertical: 16.0);
    }
  }
}

// Helper class untuk spacing
class _Spacing {
  final double horizontal;
  final double vertical;

  _Spacing({required this.horizontal, required this.vertical});
}

// ActionCard yang telah diupdate untuk lebih responsif
class ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Function() onTap;

  const ActionCard({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardSize = constraints.maxWidth;

        return AspectRatio(
          aspectRatio: 1,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            highlightColor: AppColors.secondaryColor.withOpacity(0.2),
            splashColor: AppColors.primaryColor.withOpacity(0.3),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), spreadRadius: 0, blurRadius: 10, offset: const Offset(0, 4))],
              ),
              padding: EdgeInsets.all(cardSize * 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(icon, size: cardSize * 0.3, color: AppColors.secondaryColor),
                  SizedBox(height: cardSize * 0.05),
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: _calculateFontSize(cardSize), fontWeight: FontWeight.bold, color: AppColors.secondaryColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  double _calculateFontSize(double cardSize) {
    // Font size berdasarkan ukuran card
    if (cardSize < 120) return 10;
    if (cardSize < 140) return 11;
    if (cardSize < 160) return 12;
    if (cardSize < 180) return 13;
    return 14;
  }
}

// HeaderWidget yang responsif
class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLandscape = constraints.maxWidth > constraints.maxHeight;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: isLandscape ? 12.0 : 16.0, vertical: isLandscape ? 8.0 : 12.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), spreadRadius: 1, blurRadius: 5, offset: const Offset(0, 3))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: [
                  Container(
                    width: isLandscape ? 8.0 : 10.0,
                    height: isLandscape ? 8.0 : 10.0,
                    decoration: BoxDecoration(color: AppColors.primaryColor, borderRadius: BorderRadius.circular(isLandscape ? 4.0 : 5.0)),
                  ),
                  SizedBox(width: isLandscape ? 4.0 : 6.0),
                  Text(
                    'Calderys',
                    style: TextStyle(fontSize: isLandscape ? 16.0 : 18.0, fontWeight: FontWeight.bold, color: AppColors.secondaryColor),
                  ),
                ],
              ),
              PopupMenuButton<String>(
                color: Colors.white,
                icon: Icon(Icons.account_circle, color: AppColors.primaryColor, size: isLandscape ? 22.0 : 26.0),
                onSelected: (value) async {
                  if (value == 'logout') {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: Colors.white,
                        title: const Text('Logout'),
                        content: const Text('Yakin ingin keluar?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: Text('Batal', style: TextStyle(color: AppColors.primaryColor)),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: Text('Logout', style: TextStyle(color: AppColors.primaryColor)),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      await AuthManager.logout(context);
                    }
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem<String>(
                    enabled: true,
                    value: 'username',
                    child: Row(
                      children: [
                        Icon(Icons.person, size: 18, color: Colors.deepOrange),
                        const SizedBox(width: 8),
                        Text('Operator', style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        Icon(Icons.logout, size: 18, color: AppColors.primaryColor),
                        const SizedBox(width: 8),
                        Text(
                          'Logout',
                          style: TextStyle(color: AppColors.primaryColor, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
