import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/theme_adapter.dart';
import 'settings_controller.dart';

/// The language the app speaks: the phone's, or one chosen here.
class LanguageSetting extends StatelessWidget {
  const LanguageSetting({required this.controller, super.key});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final v = context.practiceTheme.visual;
    final l = context.l10n;
    final chosen = kLanguageNames[controller.language];

    return Container(
      decoration: v.components.card.toDecoration(),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          key: const Key('settings.language'),
          contentPadding: EdgeInsets.symmetric(horizontal: v.spacing.md),
          leading: Icon(Icons.language, color: v.colors.textSecondary),
          title: Text(
            chosen ?? l.languagePhone,
            style: v.typography.bodyLarge,
          ),
          subtitle: l.isEnglish
              ? null
              : Text(l.languageNote, style: v.typography.bodySmall),
          onTap: () => _choose(context),
        ),
      ),
    );
  }

  Future<void> _choose(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor:
            context.practiceTheme.visual.components.bottomSheet.background,
        builder: (sheetContext) {
          final v = sheetContext.practiceTheme.visual;

          Widget option(String? code, String name) {
            final selected = controller.language == code;
            return ListTile(
              key: Key('language.${code ?? 'phone'}'),
              selected: selected,
              title: Text(name, style: v.typography.bodyLarge),
              trailing: selected
                  ? Icon(Icons.check_circle, color: v.colors.selected)
                  : null,
              onTap: () {
                Navigator.of(sheetContext).pop();
                controller.setLanguage(code);
              },
            );
          }

          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.8,
              ),
              child: ListView(
                key: const Key('language.list'),
                shrinkWrap: true,
                children: [
                  option(null, sheetContext.l10n.languagePhone),
                  for (final language in kLanguageNames.entries)
                    option(language.key, language.value),
                ],
              ),
            ),
          );
        },
      );
}
