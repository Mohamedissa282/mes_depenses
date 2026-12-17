import 'package:flutter/material.dart';
import 'package:mes_depenses/generated/l10n.dart';

class BaktaCegoryStyle {
  static Color getBackground(String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "restaurant":
        return const Color(0xFFFDE7CF); // orange clair
      case "transport":
        return const Color(0xFFE0ECFF); // bleu clair
      case "santé":
      case "sante":
        return const Color(0xFFFFE0E0); // rouge clair
      case "sport":
        return const Color(0xFFE3F8E6); // vert clair
      case "études":
      case "etudes":
        return const Color(0xFFF0E8FF); // violet clair
      case "sorties":
        return const Color(0xFFFFE4EE); // rose clair
      case "autres":
        return const Color(0xFFE4F7ED); // vert foncé clair
      default:
        return const Color(0xFFE5E7EB); // gris clair
    }
  }

  static IconData getIcon(String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "restaurant":
        return Icons.restaurant;
      case "transport":
        return Icons.directions_bus;
      case "santé":
      case "sante":
        return Icons.health_and_safety;
      case "sport":
        return Icons.sports_soccer;
      case "études":
      case "etudes":
        return Icons.school;
      case "sorties":
        return Icons.celebration;
      case "autres":
        return Icons.category;
      default:
        return Icons.category;
    }
  }

  static Color getIconColor(String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "restaurant":
        return const Color(0xFFB45309);
      case "transport":
        return const Color(0xFF2563EB);
      case "santé":
      case "sante":
        return const Color(0xFFDC2626);
      case "sport":
        return const Color(0xFF16A34A);
      case "études":
      case "etudes":
        return const Color(0xFF7C3AED);
      case "sorties":
        return const Color(0xFFE11D48);
      case "autres":
        return const Color(0xFF059669);
      default:
        return const Color(0xFF6B7280);
    }
  }

  static Color getGoalBackground(String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "voyage":
        return const Color(0xFFE0ECFF);

      case "achat":
        return const Color(0xFFFDE7CF);

      case "urgence":
        return const Color(0xFFFFE0E0);

      case "autres":
        return const Color(0xFFE4F7ED);

      default:
        return const Color(0xFFE5E7EB);
    }
  }
static IconData getGoalIcon(String categorie) {
  switch (categorie.trim().toLowerCase()) {
    case "voyage":
      return Icons.flight_takeoff_rounded;

    case "achat":
      return Icons.shopping_bag_outlined;

    case "urgence":
      return Icons.shield_outlined; // ou Icons.health_and_safety_outlined

    case "autres":
      return Icons.savings_outlined; // ou Icons.category_outlined

    default:
      return Icons.flag_outlined;
  }
}

  static Color getGoalIconColor(String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "voyage":
        return const Color(0xFF2563EB);

      case "achat":
        return const Color(0xFFB45309);

      case "urgence":
        return const Color(0xFFDC2626);

      case "autres":
        return const Color(0xFF059669);

      default:
        return const Color(0xFF6B7280);
    }
  }

  static String getExpenseCategoryName(BuildContext context, String categorie) {
    switch (categorie.trim().toLowerCase()) {
      case "sorties":
        return S.of(context).expenseCategoryOutings;

      case "etudes":
      case "études":
        return S.of(context).expenseCategoryStudies;

      case "restaurant":
        return S.of(context).expenseCategoryRestaurant;

      case "transport":
        return S.of(context).expenseCategoryTransport;

      case "sante":
      case "santé":
        return S.of(context).expenseCategoryHealth;

      case "sport":
        return S.of(context).expenseCategorySport;

      case "autres":
        return S.of(context).expenseCategoryOthers;

      default:
        return categorie;
    }
  }
}