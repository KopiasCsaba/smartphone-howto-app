import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/i10n/vocabulary.dart';

/// The main screen's "Enjoying Smartphone How-To?" card. Tapping its button just opens the
/// GitHub Sponsors page in the browser (no tracking).
class SponsorCard extends StatelessWidget {
  static const String sponsorUrl = 'https://github.com/sponsors/KopiasCsaba';

  const SponsorCard({super.key});

  Future<void> _open(BuildContext context) async {
    bool opened;
    try {
      opened = await launchUrl(Uri.parse(sponsorUrl), mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(T(context).sponsorNoBrowser(sponsorUrl)), duration: const Duration(seconds: 4)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = _SponsorColors.of(theme.brightness);

    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colors.cardStroke),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: colors.cardStroke, shape: BoxShape.circle),
              child: Icon(Icons.favorite, color: colors.accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    T(context).sponsorTitle,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    T(context).sponsorText,
                    style: TextStyle(fontSize: 13, color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              key: const Key('sponsorButton'),
              onPressed: () => _open(context),
              style: FilledButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: colors.onAccent,
                minimumSize: const Size(0, 40),
                padding: const EdgeInsetsDirectional.only(start: 14, end: 16),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              icon: const Icon(Icons.favorite, size: 16),
              label: Text(T(context).sponsorButton),
            ),
          ],
        ),
      ),
    );
  }
}

class _SponsorColors {
  final Color accent;
  final Color cardBackground;
  final Color cardStroke;
  final Color onAccent;

  const _SponsorColors(this.accent, this.cardBackground, this.cardStroke, this.onAccent);

  static const _light = _SponsorColors(Color(0xFFBF3989), Color(0xFFFCEFF6), Color(0xFFF3C6DE), Color(0xFFFFFFFF));
  static const _dark = _SponsorColors(Color(0xFFF778BA), Color(0xFF2A1A23), Color(0xFF5A2C45), Color(0xFF2B0A1C));

  static _SponsorColors of(Brightness brightness) => brightness == Brightness.dark ? _dark : _light;
}
