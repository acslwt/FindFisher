import 'package:flutter/material.dart';
import '../../../core/theme/anglr_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;

  static const _catches = [
    _CatchData(species: 'Pike', weight: 9.4, spot: 'Lake Verde', date: 'Jun 14'),
    _CatchData(species: 'Trout', weight: 6.7, spot: 'River Bend', date: 'Jun 10'),
    _CatchData(species: 'Bass', weight: 4.2, spot: 'North Bay', date: 'Jun 5'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnglrColors.surfacePage,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AnglrSpacing.gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  Expanded(child: Text('Profile', style: AnglrText.heading)),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.tune_outlined, color: AnglrColors.textSecondary, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: AnglrColors.surfaceCard,
                      shape: const RoundedRectangleBorder(borderRadius: AnglrRadii.smB),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AnglrSpacing.s6),

              // Avatar + info
              Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 38,
                        backgroundColor: AnglrColors.primary,
                        child: Text(
                          'AC',
                          style: AnglrText.mono(18).copyWith(color: AnglrColors.onPrimary),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            color: AnglrColors.accent,
                            shape: BoxShape.circle,
                            boxShadow: AnglrShadows.xs,
                          ),
                          child: const Icon(Icons.check, size: 13, color: AnglrColors.onPrimary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: AnglrSpacing.s4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ayoub Chenini', style: AnglrText.subhead),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 13, color: AnglrColors.textTertiary),
                            const SizedBox(width: 4),
                            Text('Grenoble, France', style: AnglrText.footnote),
                          ],
                        ),
                        const SizedBox(height: AnglrSpacing.s2),
                        Row(
                          children: [
                            _Chip(
                              label: 'Rank #6',
                              icon: Icons.emoji_events_outlined,
                              bgColor: AnglrColors.rankSoft,
                              fgColor: AnglrColors.rankStrong,
                            ),
                            const SizedBox(width: AnglrSpacing.s2),
                            _Chip(
                              label: 'Pro Angler',
                              icon: Icons.star_outline,
                              bgColor: AnglrColors.accentSoft,
                              fgColor: AnglrColors.accentStrong,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AnglrSpacing.s6),

              // Stats row
              Row(
                children: const [
                  _StatCard(label: 'Trips', value: '24', icon: Icons.navigation_outlined),
                  SizedBox(width: AnglrSpacing.s3),
                  _StatCard(label: 'Species', value: '8', icon: Icons.set_meal_outlined),
                  SizedBox(width: AnglrSpacing.s3),
                  _StatCard(label: 'Best (lb)', value: '9.4', icon: Icons.emoji_events_outlined),
                ],
              ),
              const SizedBox(height: AnglrSpacing.s6),

              // Recent catches
              Row(
                children: [
                  Expanded(child: Text('Recent Catches', style: AnglrText.subhead)),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'See all',
                      style: AnglrText.callout.copyWith(color: AnglrColors.textLink),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AnglrSpacing.s3),
              ..._catches.map(
                (c) => Padding(
                  padding: const EdgeInsets.only(bottom: AnglrSpacing.s2),
                  child: _CatchRow(data: c),
                ),
              ),
              const SizedBox(height: AnglrSpacing.s6),

              // Settings section
              Text('Settings', style: AnglrText.subhead),
              const SizedBox(height: AnglrSpacing.s3),
              Container(
                decoration: const BoxDecoration(
                  color: AnglrColors.surfaceCard,
                  borderRadius: AnglrRadii.lgB,
                  boxShadow: AnglrShadows.xs,
                ),
                child: Column(
                  children: [
                    _ToggleRow(
                      icon: Icons.notifications_outlined,
                      label: 'Notifications',
                      description: 'Biting alerts & leaderboard updates',
                      value: _notificationsEnabled,
                      onChanged: (v) => setState(() => _notificationsEnabled = v),
                    ),
                    const Divider(height: 1, indent: 56, color: AnglrColors.borderSubtle),
                    _ToggleRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location sharing',
                      description: 'Share your spots with friends',
                      value: _locationEnabled,
                      onChanged: (v) => setState(() => _locationEnabled = v),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AnglrSpacing.s4),

              // Sign out
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AnglrColors.dangerSoft,
                    foregroundColor: AnglrColors.danger,
                    elevation: 0,
                  ),
                  child: const Text('Sign out'),
                ),
              ),
              const SizedBox(height: AnglrSpacing.s4),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Small widgets ───────────────────────────────────────────────────────────

class _Chip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color fgColor;

  const _Chip({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.fgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: AnglrRadii.pillB),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: fgColor),
          const SizedBox(width: 4),
          Text(label, style: AnglrText.caption.copyWith(color: fgColor)),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AnglrSpacing.s4, horizontal: AnglrSpacing.s3),
        decoration: const BoxDecoration(
          color: AnglrColors.surfaceCard,
          borderRadius: AnglrRadii.lgB,
          boxShadow: AnglrShadows.xs,
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: AnglrColors.primary),
            const SizedBox(height: AnglrSpacing.s2),
            Text(value, style: AnglrText.mono(20)),
            const SizedBox(height: 2),
            Text(label, style: AnglrText.caption),
          ],
        ),
      ),
    );
  }
}

class _CatchRow extends StatelessWidget {
  final _CatchData data;
  const _CatchRow({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AnglrSpacing.s4),
      decoration: const BoxDecoration(
        color: AnglrColors.surfaceCard,
        borderRadius: AnglrRadii.mdB,
        boxShadow: AnglrShadows.xs,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AnglrColors.accentSoft,
              borderRadius: AnglrRadii.smB,
            ),
            child: const Icon(Icons.set_meal_outlined, color: AnglrColors.accentStrong, size: 20),
          ),
          const SizedBox(width: AnglrSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.species,
                  style: AnglrText.callout.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(data.spot, style: AnglrText.footnote),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${data.weight} lb',
                style: AnglrText.mono(15).copyWith(color: AnglrColors.primary),
              ),
              Text(data.date, style: AnglrText.footnote),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AnglrSpacing.s4, AnglrSpacing.s2, AnglrSpacing.s2, AnglrSpacing.s2),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AnglrColors.textSecondary),
          const SizedBox(width: AnglrSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AnglrText.body),
                Text(description, style: AnglrText.footnote),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _CatchData {
  final String species;
  final double weight;
  final String spot;
  final String date;

  const _CatchData({
    required this.species,
    required this.weight,
    required this.spot,
    required this.date,
  });
}
