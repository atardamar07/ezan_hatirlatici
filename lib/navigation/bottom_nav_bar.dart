import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services/ad_service.dart';
import '../widgets/line_icons.dart';

/// Alt sekmeler: uygulamanın özü (vakitler, kıble, takvim); ekstralar "Daha fazla" panelinde
enum NavigationTab { home, qibla, calendar }

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({super.key, required this.currentTab, this.onReturnFrom});

  final NavigationTab currentTab;

  /// "Daha fazla"dan açılan bir ekrandan dönünce o ekranın rotasıyla çağrılır
  final void Function(String route)? onReturnFrom;

  static const _routes = ['/home', '/qibla', '/calendar'];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    NavigationDestination tab(LineGlyph glyph, String label) => NavigationDestination(
          icon: LineIcon(glyph, color: scheme.onSurface.withValues(alpha: 0.6)),
          selectedIcon: LineIcon(glyph, color: scheme.primary),
          label: label,
        );

    return DecoratedBox(
      decoration: BoxDecoration(border: Border(top: BorderSide(color: scheme.outlineVariant))),
      child: NavigationBar(
        selectedIndex: currentTab.index,
        onDestinationSelected: (index) {
          if (index == _routes.length) {
            _showMore(context);
          } else if (index != currentTab.index) {
            Navigator.pushReplacementNamed(context, _routes[index]);
          }
        },
        destinations: [
          tab(LineGlyph.prayers, loc.home),
          tab(LineGlyph.qibla, loc.qiblaTab),
          tab(LineGlyph.calendar, loc.calendarTitle),
          tab(LineGlyph.more, loc.more),
        ],
      ),
    );
  }

  Future<void> _showMore(BuildContext context) async {
    final route = await showModalBottomSheet<String>(
      context: context,
      builder: (_) => const _MoreSheet(),
    );
    if (route == null || !context.mounted) return;

    await Navigator.pushNamed(context, route);
    onReturnFrom?.call(route);
    // AdMob politikası: geçiş reklamı yalnızca doğal geçiş anında (bir ekrandan dönüşte),
    // sıklık sınırıyla; reklamsız ekranından dönen kullanıcıya gösterilmez
    final ads = AdService();
    if (route != '/donate' && await ads.shouldShowAd()) ads.showInterstitialAd();
  }
}

/// Alttan açılan, üstü kemer biçiminde panel
class _MoreSheet extends StatelessWidget {
  const _MoreSheet();

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final items = [
      (LineGlyph.tasbih, loc.dhikrCounter, '/zikirmatik'),
      (LineGlyph.bell, loc.notificationsTitle, '/notifications'),
      (LineGlyph.settings, loc.settings, '/settings'),
      (LineGlyph.star, loc.adFreeTitle, '/donate'),
    ];

    return CustomPaint(
      painter: _SheetPainter(fill: scheme.surfaceContainerLowest, edge: scheme.outline, accent: scheme.primary),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 56, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(loc.more, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 2.6,
                children: [
                  for (final (glyph, label, route) in items)
                    Material(
                      color: scheme.surface,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: scheme.outlineVariant),
                        borderRadius:
                            const BorderRadius.vertical(top: Radius.circular(16), bottom: Radius.circular(6)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => Navigator.pop(context, route),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            children: [
                              LineIcon(glyph, size: 26, color: scheme.primary),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodyLarge),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SheetPainter extends CustomPainter {
  _SheetPainter({required this.fill, required this.edge, required this.accent});

  final Color fill, edge, accent;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height, mid = w / 2;
    // Düz omuzlar ortada sivri bir kemere yükselir
    final path = Path()
      ..moveTo(0, h)
      ..lineTo(0, 54)
      ..quadraticBezierTo(0, 34, 24, 34)
      ..lineTo(mid - 70, 34)
      ..quadraticBezierTo(mid - 44, 34, mid - 30, 16)
      ..quadraticBezierTo(mid, -12, mid + 30, 16)
      ..quadraticBezierTo(mid + 44, 34, mid + 70, 34)
      ..lineTo(w - 24, 34)
      ..quadraticBezierTo(w, 34, w, 54)
      ..lineTo(w, h)
      ..close();
    canvas.drawShadow(path, Colors.black, 6, false);
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = edge,
    );
    // Kemerin tepesinde küçük tutamak
    canvas.drawPath(
      Path()
        ..moveTo(mid - 12, 20)
        ..lineTo(mid, 10)
        ..lineTo(mid + 12, 20),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round
        ..color = accent,
    );
  }

  @override
  bool shouldRepaint(_SheetPainter old) => old.fill != fill || old.edge != edge || old.accent != accent;
}
