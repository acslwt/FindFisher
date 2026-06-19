import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../core/theme/anglr_theme.dart';
import '../domain/spot.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Spot? _selectedSpot;

  static const _spots = [
    Spot(
      id: '1',
      name: 'Lake Verde',
      lat: 45.8326,
      lng: 6.8652,
      isActive: true,
      species: ['Trout', 'Pike'],
    ),
    Spot(
      id: '2',
      name: 'River Bend',
      lat: 45.8120,
      lng: 6.8900,
      isActive: false,
      species: ['Bass', 'Carp'],
    ),
    Spot(
      id: '3',
      name: 'North Bay',
      lat: 45.8500,
      lng: 6.8400,
      isActive: true,
      species: ['Perch', 'Bream'],
    ),
    Spot(
      id: '4',
      name: 'Granite Cove',
      lat: 45.8200,
      lng: 6.8550,
      isActive: false,
      species: ['Pike', 'Eel'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: const LatLng(45.8326, 6.8652),
              initialZoom: 13,
              onTap: (_, __) => setState(() => _selectedSpot = null),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.anglr.app',
              ),
              MarkerLayer(
                markers: _spots
                    .map(
                      (spot) => Marker(
                        point: LatLng(spot.lat, spot.lng),
                        width: 44,
                        height: 44,
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedSpot = spot),
                          child: _SpotMarker(
                            isActive: spot.isActive,
                            isSelected: _selectedSpot?.id == spot.id,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),

          // Search bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AnglrSpacing.gutter),
              child: Container(
                decoration: const BoxDecoration(
                  color: AnglrColors.surfaceCard,
                  borderRadius: AnglrRadii.mdB,
                  boxShadow: AnglrShadows.md,
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search spots…',
                    hintStyle: AnglrText.body.copyWith(color: AnglrColors.textTertiary),
                    prefixIcon: const Icon(
                      Icons.search_outlined,
                      color: AnglrColors.textTertiary,
                      size: 18,
                    ),
                    border: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),
          ),

          // Active spot count chip
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 76, right: AnglrSpacing.gutter),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: const BoxDecoration(
                    color: AnglrColors.surfaceCard,
                    borderRadius: AnglrRadii.pillB,
                    boxShadow: AnglrShadows.sm,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AnglrColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${_spots.where((s) => s.isActive).length} biting',
                        style: AnglrText.caption.copyWith(color: AnglrColors.accentStrong),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Selected spot card
          if (_selectedSpot != null)
            Positioned(
              left: AnglrSpacing.gutter,
              right: AnglrSpacing.gutter,
              bottom: AnglrSpacing.s6,
              child: _SpotCard(spot: _selectedSpot!),
            ),
        ],
      ),
      floatingActionButton: _selectedSpot == null
          ? FloatingActionButton.extended(
              onPressed: () {},
              backgroundColor: AnglrColors.primary,
              foregroundColor: AnglrColors.onPrimary,
              elevation: 2,
              icon: const Icon(Icons.navigation_outlined, size: 18),
              label: Text(
                'Start trip',
                style: AnglrText.callout.copyWith(
                  color: AnglrColors.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : null,
    );
  }
}

class _SpotMarker extends StatelessWidget {
  final bool isActive;
  final bool isSelected;

  const _SpotMarker({required this.isActive, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? AnglrColors.primary
        : isActive
            ? AnglrColors.accent
            : AnglrColors.textDisabled;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AnglrColors.surfaceCard, width: 2.5),
        boxShadow: isSelected ? AnglrShadows.md : AnglrShadows.sm,
      ),
      child: const Icon(Icons.set_meal_outlined, color: AnglrColors.onPrimary, size: 18),
    );
  }
}

class _SpotCard extends StatelessWidget {
  final Spot spot;

  const _SpotCard({required this.spot});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AnglrSpacing.s5),
      decoration: const BoxDecoration(
        color: AnglrColors.surfaceCard,
        borderRadius: AnglrRadii.lgB,
        boxShadow: AnglrShadows.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(child: Text(spot.name, style: AnglrText.subhead)),
              if (spot.isActive)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: const BoxDecoration(
                    color: AnglrColors.accentSoft,
                    borderRadius: AnglrRadii.pillB,
                  ),
                  child: Text(
                    'Biting now',
                    style: AnglrText.caption.copyWith(color: AnglrColors.accentStrong),
                  ),
                )
              else
                Text('Quiet', style: AnglrText.caption),
            ],
          ),
          const SizedBox(height: AnglrSpacing.s3),
          Wrap(
            spacing: AnglrSpacing.s2,
            runSpacing: AnglrSpacing.s1,
            children: spot.species
                .map(
                  (s) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: const BoxDecoration(
                      color: AnglrColors.surfaceSunken,
                      borderRadius: AnglrRadii.pillB,
                    ),
                    child: Text(s, style: AnglrText.caption),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: AnglrSpacing.s4),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Go to spot'),
            ),
          ),
        ],
      ),
    );
  }
}
