import 'package:flutter/material.dart';
import 'package:mes_depenses/color.dart';
import 'package:mes_depenses/generated/l10n.dart';
import 'package:mes_depenses/pages/acceuil/aceuil_page.dart';
import 'package:mes_depenses/pages/categorie/depense_page.dart';
import 'package:mes_depenses/pages/historique/historique_page.dart';
import 'package:mes_depenses/pages/home/home_page.dart';
import 'package:mes_depenses/pages/objectifs/goals_page.dart';

import 'package:mes_depenses/pages/settings/setting_page.dart';

class ButomNavigationBarPage extends StatefulWidget {
  final int initialIndex;
  const ButomNavigationBarPage({super.key, required this.initialIndex});

  @override
  State<ButomNavigationBarPage> createState() => _ButomNavigationBarState();
}

class _ButomNavigationBarState extends State<ButomNavigationBarPage> {
  late int slected;
   @override
  void initState() {
    super.initState();
    slected = widget.initialIndex;
  }
  
  List<Widget> pages = [
    HomePage(),
    HistoriquePage(),
    AjouteDepense(),
     GoalsPage(),
    SettingPage(),
   
  ];

  void _onTap(int i) {
    setState(() {
      slected = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: slected,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        backgroundColor: AppColors.surface,
        elevation: 0,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: S.of(context).home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: S.of(context).history,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_rounded),
            label: S.of(context).category,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flag_outlined),
            activeIcon: Icon(Icons.flag),
            label: 'Objectifs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: S.of(context).profile,
          ),
        ],
      ),

      body: IndexedStack(index: slected, children: pages),
    );
  }
}
