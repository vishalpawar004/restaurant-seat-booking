import 'package:flutter/material.dart';
import 'package:restaurant_seat_booking/theme/apptheme.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _Restaurant {
  final String name;
  final String cuisine;
  final double rating;
  final String distance;
  final IconData icon;

  const _Restaurant({
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.distance,
    required this.icon,
  });
}

class _HomepageState extends State<Homepage> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilter = 0;
  int _selectedTab = 0;

  final List<String> _filters = const ['All', 'Nearby', 'Top Rated', 'Available Now'];

  final List<_Restaurant> _restaurants = const [
    _Restaurant(
      name: 'The Copper Kettle',
      cuisine: 'North Indian · Multicuisine',
      rating: 4.6,
      distance: '1.2 km',
      icon: Icons.ramen_dining,
    ),
    _Restaurant(
      name: 'Olive & Vine Bistro',
      cuisine: 'Italian · Continental',
      rating: 4.4,
      distance: '2.0 km',
      icon: Icons.local_pizza,
    ),
    _Restaurant(
      name: 'Spice Route',
      cuisine: 'South Indian · Coastal',
      rating: 4.8,
      distance: '0.8 km',
      icon: Icons.rice_bowl,
    ),
    _Restaurant(
      name: 'Grill & Chill',
      cuisine: 'BBQ · Steakhouse',
      rating: 4.3,
      distance: '3.1 km',
      icon: Icons.kebab_dining,
    ),
    _Restaurant(
      name: 'Sakura Sushi Bar',
      cuisine: 'Japanese · Sushi',
      rating: 4.7,
      distance: '1.6 km',
      icon: Icons.set_meal,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.kBeige,
      extendBody: true,
      bottomNavigationBar: _AnimatedBottomNavBar(
        selectedIndex: _selectedTab,
        icons: const [Icons.location_on_outlined, Icons.qr_code_scanner_rounded, Icons.history_rounded],
        labels: const ['Nearby', 'Scan', 'History'],
        onTap: (index) => setState(() => _selectedTab = index),
      ),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 20),
                    _buildSearchBar(),
                    const SizedBox(height: 18),
                    _buildFilterChips(),
                    const SizedBox(height: 22),
                    Text(
                      'Restaurants near you',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_restaurants.length} places available for booking',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final restaurant = _restaurants[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _RestaurantCard(restaurant: restaurant),
                    );
                  },
                  childCount: _restaurants.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 110)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Find a table',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontSize: 26),
            ),
            const SizedBox(height: 4),
            Text(
              'Book your seat in seconds.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppTheme.kOffWhite,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.kBorderLight),
          ),
          child: const Icon(Icons.notifications_none, color: AppTheme.kTextBlack),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.kOffWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.kBorderLight),
      ),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(fontSize: 14, color: AppTheme.kTextBlack),
        decoration: InputDecoration(
          hintText: 'Search restaurants, cuisines...',
          hintStyle: const TextStyle(color: AppTheme.kTextMuted, fontSize: 14),
          prefixIcon: const Icon(Icons.search, color: AppTheme.kMustardDark, size: 22),
          filled: true,
          fillColor: AppTheme.kOffWhite,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final isSelected = index == _selectedFilter;
          return ChoiceChip(
            label: Text(_filters[index]),
            selected: isSelected,
            onSelected: (_) => setState(() => _selectedFilter = index),
            backgroundColor: AppTheme.kOffWhite,
            selectedColor: AppTheme.kMustard,
            labelStyle: TextStyle(
              color: isSelected ? AppTheme.kTextOnMustard : AppTheme.kTextBlack,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected ? AppTheme.kMustard : AppTheme.kBorderLight,
              ),
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }
}

/// Modern floating bottom nav bar — icon-only.
/// A mustard "pill" glides beneath the active icon, the active icon
/// pops with a spring scale + lift, and the center (scan) item is a
/// raised circular button that pulses gently to draw the eye.
/// Clean, professional floating bottom nav bar.
/// A sliding mustard pill glides behind the selected icon+label,
/// giving clear visual feedback without being flashy.
/// Professional floating bottom nav bar with a genuinely sliding
/// mustard indicator (AnimatedPositioned) behind the active icon+label,
/// and theme-consistent muted styling for inactive items.
class _AnimatedBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<IconData> icons;
  final List<String> labels;
  final ValueChanged<int> onTap;

  const _AnimatedBottomNavBar({
    required this.selectedIndex,
    required this.icons,
    required this.labels,
    required this.onTap,
  });

  static const double _barHeight = 66;
  static const double _hPadding = 8;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: Container(
        height: _barHeight,
        padding: const EdgeInsets.all(_hPadding),
        decoration: BoxDecoration(
          color: AppTheme.kTextBlack,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.20),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final itemCount = icons.length;
            final slotWidth = constraints.maxWidth / itemCount;
            final slotHeight = constraints.maxHeight;

            return Stack(
              children: [
                // Sliding mustard indicator — genuinely animates position,
                // not just a color swap, so it reads as intentional motion.
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  left: slotWidth * selectedIndex,
                  top: 0,
                  width: slotWidth,
                  height: slotHeight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.kMustard,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                // Icon + label row, sitting above the sliding pill.
                Row(
                  children: List.generate(itemCount, (index) {
                    final isSelected = index == selectedIndex;
                    return SizedBox(
                      width: slotWidth,
                      height: slotHeight,
                      child: GestureDetector(
                        onTap: () => onTap(index),
                        behavior: HitTestBehavior.opaque,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                icons[index],
                                size: 20,
                                color: isSelected
                                    ? AppTheme.kTextOnMustard
                                    : AppTheme.kMustardLight.withOpacity(0.55),
                              ),
                              AnimatedSize(
                                duration: const Duration(milliseconds: 220),
                                curve: Curves.easeOutCubic,
                                child: isSelected
                                    ? Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    labels[index],
                                    style: const TextStyle(
                                      color: AppTheme.kTextOnMustard,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


/// A single icon-only nav item that lifts, scales, and glows softly
/// when selected, with a smooth animated transition between states.
class _NavIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutBack,
        width: 46,
        height: 46,
        alignment: Alignment.center,
        transform: isSelected
            ? (Matrix4.identity()..translate(0.0, -4.0))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppTheme.kMustard.withOpacity(0.18) : Colors.transparent,
        ),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,
          scale: isSelected ? 1.15 : 1.0,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              icon,
              key: ValueKey(isSelected),
              color: isSelected ? AppTheme.kMustard : AppTheme.kTextMuted,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class _RestaurantCard extends StatelessWidget {
  final _Restaurant restaurant;

  const _RestaurantCard({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.kOffWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.kBorderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppTheme.kMustardLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(restaurant.icon, color: AppTheme.kTextOnMustard, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  restaurant.name,
                  style: const TextStyle(
                    color: AppTheme.kTextBlack,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  restaurant.cuisine,
                  style: const TextStyle(color: AppTheme.kTextMuted, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppTheme.kMustardDark, size: 16),
                    const SizedBox(width: 2),
                    Text(
                      restaurant.rating.toString(),
                      style: const TextStyle(
                        color: AppTheme.kTextBlack,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.place_outlined, color: AppTheme.kTextMuted, size: 14),
                    const SizedBox(width: 2),
                    Text(
                      restaurant.distance,
                      style: const TextStyle(color: AppTheme.kTextMuted, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.kMustard,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              'Book',
              style: TextStyle(
                color: AppTheme.kTextOnMustard,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}