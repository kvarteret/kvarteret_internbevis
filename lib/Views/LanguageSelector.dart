import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';
import '../Providers/LanguageProvider.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption(
              context,
              languageProvider,
              'no',
              AppLocalizations.of(context)!.norwegian,
              'NO',
            ),
            const Divider(height: 1),
            _buildLanguageOption(
              context,
              languageProvider,
              'en',
              AppLocalizations.of(context)!.english,
              'EN',
            ),
          ],
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    LanguageProvider provider,
    String languageCode,
    String languageName,
    String abbreviation,
  ) {
    final isSelected = provider.currentLocale.languageCode == languageCode;

    return InkWell(
      onTap: () {
        provider.changeLanguage(languageCode);
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: isSelected ? Colors.grey.shade100 : Colors.transparent,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
              ),
              child: Center(
                child: Text(
                  abbreviation,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Text(
              languageName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            if (isSelected)
              Icon(
                Icons.check,
                color: Colors.grey.shade700,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
