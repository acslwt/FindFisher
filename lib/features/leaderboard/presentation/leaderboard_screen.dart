import 'package:flutter/material.dart';
import '../../../core/theme/anglr_theme.dart';
import '../domain/angler.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  int _selectedPeriod = 0;

  static const _anglers = [
    Angler(rank: 1, name: 'Jake Moreau', bestCatch: 12.4, species: 'Pike', trips: 8, avatarInitials: 'JM'),
    Angler(rank: 2, name: 'Sofia Lund', bestCatch: 11.1, species: 'Trout', trips: 6, avatarInitials: 'SL'),
    Angler(rank: 3, name: 'Carlos Vega', bestCatch: 9.8, species: 'Bass', trips: 11, avatarInitials: 'CV'),
    Angler(rank: 4, name: 'Mia Chen', bestCatch: 8.5, species: 'Carp', trips: 5, avatarInitials: 'MC'),
    Angler(rank: 5, name: 'Tom Weiss', bestCatch: 7.9, species: 'Perch', trips: 7, avatarInitials: 'TW'),
    Angler(rank: 6, name: 'Ayoub C.', bestCatch: 7.2, species: 'Pike', trips: 4, avatarInitials: 'AC', isCurrentUser: true),
    Angler(rank: 7, name: 'Nina Park', bestCatch: 6.8, species: 'Bream', trips: 3, avatarInitials: 'NP'),
    Angler(rank: 8, name: 'Luca Rossi', bestCatch: 6.1, species: 'Trout', trips: 9, avatarInitials: 'LR'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AnglrColors.surfacePage,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AnglrSpacing.gutter,
                AnglrSpacing.s6,
                AnglrSpacing.gutter,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Leaderboard', style: AnglrText.heading),
                  const SizedBox(height: AnglrSpacing.s4),
                  _PeriodSelector(
                    selected: _selectedPeriod,
                    onChanged: (i) => setState(() => _selectedPeriod = i),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AnglrSpacing.s5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AnglrSpacing.gutter),
              child: _Podium(top3: _anglers.take(3).toList()),
            ),
            const SizedBox(height: AnglrSpacing.s4),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: AnglrSpacing.gutter),
                itemCount: _anglers.length - 3,
                separatorBuilder: (_, __) => const SizedBox(height: AnglrSpacing.s2),
                itemBuilder: (_, i) => _AnglerRow(angler: _anglers[i + 3]),
              ),
            ),
            const SizedBox(height: AnglrSpacing.s4),
          ],
        ),
      ),
    );
  }
}

class _PeriodSelector extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _PeriodSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AnglrColors.surfaceSunken,
        borderRadius: AnglrRadii.pillB,
      ),
      padding: const EdgeInsets.all(3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: ['Week', 'Month', 'All time'].asMap().entries.map((e) {
          final isSelected = e.key == selected;
          return GestureDetector(
            onTap: () => onChanged(e.key),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AnglrColors.surfaceCard : Colors.transparent,
                borderRadius: AnglrRadii.pillB,
                boxShadow: isSelected ? AnglrShadows.xs : null,
              ),
              child: Text(
                e.value,
                style: AnglrText.callout.copyWith(
                  color: isSelected ? AnglrColors.textPrimary : AnglrColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  final List<Angler> top3;
  const _Podium({required this.top3});

  @override
  Widget build(BuildContext context) {
    // Order: 2nd | 1st | 3rd
    final ordered = [top3[1], top3[0], top3[2]];
    final heights = [60.0, 80.0, 50.0];

    return Container(
      padding: const EdgeInsets.fromLTRB(AnglrSpacing.s4, AnglrSpacing.s5, AnglrSpacing.s4, 0),
      decoration: const BoxDecoration(
        color: AnglrColors.surfaceCard,
        borderRadius: AnglrRadii.lgB,
        boxShadow: AnglrShadows.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(
          3,
          (i) => _PodiumItem(angler: ordered[i], barHeight: heights[i]),
        ),
      ),
    );
  }
}

class _PodiumItem extends StatelessWidget {
  final Angler angler;
  final double barHeight;

  const _PodiumItem({required this.angler, required this.barHeight});

  Color get _rankColor {
    switch (angler.rank) {
      case 1:
        return AnglrColors.rankStrong;
      case 2:
        return AnglrColors.textSecondary;
      case 3:
        return const Color(0xFFB87333);
      default:
        return AnglrColors.textTertiary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFirst = angler.rank == 1;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: isFirst ? 28 : 22,
          backgroundColor: AnglrColors.primary,
          child: Text(
            angler.avatarInitials,
            style: AnglrText.mono(isFirst ? 14 : 11).copyWith(color: AnglrColors.onPrimary),
          ),
        ),
        const SizedBox(height: AnglrSpacing.s2),
        Text(
          angler.name.split(' ').first,
          style: AnglrText.caption.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 2),
        Text(
          '${angler.bestCatch} lb',
          style: AnglrText.mono(13).copyWith(color: _rankColor),
        ),
        const SizedBox(height: AnglrSpacing.s2),
        Container(
          width: 64,
          height: barHeight,
          decoration: BoxDecoration(
            color: _rankColor.withOpacity(0.15),
            borderRadius: const BorderRadius.vertical(top: AnglrRadii.sm),
          ),
          alignment: Alignment.center,
          child: Text(
            '${angler.rank}',
            style: AnglrText.mono(22).copyWith(color: _rankColor),
          ),
        ),
      ],
    );
  }
}

class _AnglerRow extends StatelessWidget {
  final Angler angler;
  const _AnglerRow({required this.angler});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AnglrSpacing.s4,
        vertical: AnglrSpacing.s3,
      ),
      decoration: BoxDecoration(
        color: angler.isCurrentUser ? AnglrColors.ocean100 : AnglrColors.surfaceCard,
        borderRadius: AnglrRadii.mdB,
        border: angler.isCurrentUser
            ? Border.all(color: AnglrColors.borderFocus, width: 1.5)
            : null,
        boxShadow: AnglrShadows.xs,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Text(
              '${angler.rank}',
              style: AnglrText.mono(14).copyWith(color: AnglrColors.textTertiary),
            ),
          ),
          CircleAvatar(
            radius: 18,
            backgroundColor:
                angler.isCurrentUser ? AnglrColors.primary : AnglrColors.surfaceSunken,
            child: Text(
              angler.avatarInitials,
              style: AnglrText.mono(10).copyWith(
                color: angler.isCurrentUser
                    ? AnglrColors.onPrimary
                    : AnglrColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: AnglrSpacing.s3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  angler.name,
                  style: AnglrText.callout.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(angler.species, style: AnglrText.footnote),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${angler.bestCatch} lb',
                style: AnglrText.mono(15).copyWith(color: AnglrColors.primary),
              ),
              Row(
                children: [
                  const Icon(Icons.navigation_outlined, size: 11, color: AnglrColors.textTertiary),
                  const SizedBox(width: 3),
                  Text('${angler.trips} trips', style: AnglrText.footnote),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
