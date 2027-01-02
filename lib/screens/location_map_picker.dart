import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;

import '../l10n/basic_translations.dart';
import '../services/language_preference_service.dart';
import '../theme/app_theme.dart';

/// Pick a place on a map for prayer times and the Qibla, as the easy way next
/// to typing latitude and longitude (the typed fields stay, and work offline).
///
/// Uses `flutter_map` with OpenStreetMap tiles, as [QiblaMapView] already
/// does: no new package, no bundled data, tiles only while this screen is
/// open and online. Move the map so the pin in the middle sits on your place,
/// or tap a spot; Save returns it. Pops with an [ll.LatLng], or null.
///
/// Lightweight gate (skill `lightweight-feature-rules`): 1 no startup work;
/// 2 built when the user opens it; 3 0 MB bundled, tiles from the network on
/// demand; 4 only flutter_map's tile cache for this screen, freed on close;
/// 5 no heavy CPU; 6 no database; 7 loaded on the user's tap; 8 released on
/// pop; 9 Home untouched; 10 asks nothing (no permission, no sign-in).
class LocationMapPicker extends StatefulWidget {
  const LocationMapPicker({super.key, this.initial, this.showTiles = true});

  /// Where the map opens: the place in use now, if any.
  final ll.LatLng? initial;

  /// Street tiles from the network; off in widget tests.
  final bool showTiles;

  /// The world view used when no place is known yet.
  static const worldCentre = ll.LatLng(21.4225, 39.8262);

  @override
  State<LocationMapPicker> createState() => _LocationMapPickerState();
}

class _LocationMapPickerState extends State<LocationMapPicker> {
  final _map = MapController();
  late ll.LatLng _centre = widget.initial ?? LocationMapPicker.worldCentre;

  String get _lang => LanguagePreferenceService.currentLanguage;

  String _coords(ll.LatLng p) => '${p.latitude.toStringAsFixed(4)}, ${p.longitude.toStringAsFixed(4)}';

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = _lang;
    return Scaffold(
      appBar: AppBar(title: Text(basicText('map_picker_title', lang))),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _map,
            options: MapOptions(
              initialCenter: _centre,
              initialZoom: widget.initial == null ? 3 : 12,
              minZoom: 2,
              maxZoom: 18,
              interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
              onPositionChanged: (camera, _) => setState(() => _centre = camera.center),
              onTap: (_, point) => _map.move(point, _map.camera.zoom),
            ),
            children: [
              if (widget.showTiles)
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.talibalilm.app',
                ),
              if (widget.showTiles)
                const RichAttributionWidget(attributions: [TextSourceAttribution('© OpenStreetMap contributors')]),
            ],
          ),
          // the pin stays in the middle; the map moves under it
          const IgnorePointer(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 40),
                child: Icon(Icons.location_on_rounded, key: ValueKey('map-picker-pin'), size: 44, color: AppColors.primaryDark),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 12,
            child: Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(basicText('map_picker_hint', lang), style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                    child: Text(_coords(_centre),
                        key: const ValueKey('map-picker-coords'),
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.ltr,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                  ),
                  FilledButton.icon(
                    key: const ValueKey('map-picker-save'),
                    onPressed: () => Navigator.of(context).pop(_centre),
                    icon: const Icon(Icons.check_rounded),
                    label: Text(basicText('save_location_action', lang)),
                  ),
                  const SizedBox(height: 6),
                  Text(basicText('map_picker_offline_note', lang),
                      textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
