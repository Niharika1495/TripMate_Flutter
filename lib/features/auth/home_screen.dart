import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/widgets/trip_mate_logo.dart';
import 'package:tripmate_app/features/auth/screens/profile_screen.dart';
import 'package:tripmate_app/features/auth/screens/trip_screen.dart';
import 'package:tripmate_app/features/auth/screens/famous_places_screen.dart';
import 'package:tripmate_app/features/auth/screens/auth_choice_screen.dart';
import 'package:tripmate_app/features/auth/screens/help_screen.dart'; // ✅ Added import

class IndianState {
  final String name;
  final String imagePath;

  IndianState({required this.name, required this.imagePath});
}

final List<IndianState> allIndianStates = [
  'Andhra Pradesh', 'Arunachal Pradesh', 'Assam', 'Bihar', 'Chhattisgarh',
  'Goa', 'Gujarat', 'Haryana', 'Himachal Pradesh', 'Jharkhand', 'Karnataka',
  'Kerala', 'Madhya Pradesh', 'Maharashtra', 'Manipur', 'Meghalaya',
  'Mizoram', 'Nagaland', 'Odisha', 'Punjab', 'Rajasthan', 'Sikkim',
  'Tamil Nadu', 'Telangana', 'Tripura', 'Uttar Pradesh', 'Uttarakhand',
  'West Bengal', 'Andaman and Nicobar Islands', 'Chandigarh',
  'Dadra and Nagar Haveli and Daman and Diu', 'Delhi', 'Jammu and Kashmir',
  'Ladakh', 'Lakshadweep', 'Puducherry'
].map((name) => IndianState(
  name: name,
  imagePath: 'assets/images/${name.toLowerCase().replaceAll(' ', '_').replaceAll(',', '').replaceAll('&', 'and')}.jpg',
)).toList();

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userEmail;

  const HomeScreen({super.key, required this.userName, required this.userEmail});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late final List<Widget> _widgetOptions;
  final TextEditingController _searchController = TextEditingController();
  late List<IndianState> _filteredStates;

  @override
  void initState() {
    super.initState();
    _filteredStates = allIndianStates;
    _widgetOptions = [
      _buildExploreScreen(),
      const TripScreen(),
      ProfileScreen(userName: widget.userName, userEmail: widget.userEmail),
    ];
  }

  void _filterStates(String query) {
    final lower = query.toLowerCase();
    setState(() {
      _filteredStates = allIndianStates.where((state) => state.name.toLowerCase().contains(lower)).toList();
    });
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  Widget _buildStateGrid() {
    if (_filteredStates.isEmpty && _searchController.text.isNotEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.only(top: 50),
          child: Text(
            'No state found matching your search.',
            style: TextStyle(color: SecondaryTextColor, fontSize: 16),
          ),
        ),
      );
    }

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: _filteredStates.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final state = _filteredStates[index];
        return _HoverZoomCard(state: state);
      },
    );
  }

  Widget _buildExploreScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _searchController,
            onChanged: _filterStates,
            style: const TextStyle(color: PrimaryTextColor),
            decoration: InputDecoration(
              hintText: 'Search states, e.g., Kerala, Rajasthan...',
              hintStyle: const TextStyle(color: SecondaryTextColor),
              prefixIcon: const Icon(Icons.search, color: SecondaryTextColor),
              fillColor: CardBackgroundColor,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 30),
          _buildStateGrid(),
        ],
      ),
    );
  }

  void _showMenuOption(String value) {
    if (value == 'help') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HelpScreen(
            userName: widget.userName,
            userEmail: widget.userEmail,
          ),
        ),
      );
    } else if (value == 'logout') {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const AuthChoiceScreen()),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: _selectedIndex == 0
          ? AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Hi, ${widget.userName}!',
              style: const TextStyle(
                color: PrimaryTextColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            const TripMateLogo(width: 150, height: 50),
            PopupMenuButton<String>(
              icon: const Icon(Icons.menu, color: PrimaryTextColor),
              color: CardBackgroundColor,
              onSelected: _showMenuOption,
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'help',
                  child: Row(
                    children: [
                      Icon(Icons.help_outline, color: SecondaryTextColor),
                      SizedBox(width: 10),
                      Text('Help', style: TextStyle(color: PrimaryTextColor)),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.redAccent),
                      SizedBox(width: 10),
                      Text('Logout', style: TextStyle(color: PrimaryTextColor)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: AppBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      )
          : null,

      // ✅ AnimatedSwitcher with Fade + Zoom
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeInOut,
                ),
              ),
              child: child,
            ),
          );
        },
        child: _widgetOptions[_selectedIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppBackgroundColor,
        selectedItemColor: PrimaryGradientStart,
        unselectedItemColor: SecondaryTextColor,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

//
// ✅ Hover/Tap Zoom Card
//
class _HoverZoomCard extends StatefulWidget {
  final IndianState state;

  const _HoverZoomCard({Key? key, required this.state}) : super(key: key);

  @override
  State<_HoverZoomCard> createState() => _HoverZoomCardState();
}

class _HoverZoomCardState extends State<_HoverZoomCard> {
  bool _isHovered = false;

  void _onTap() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FamousPlacesScreen(stateName: widget.state.name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedScale(
          scale: _isHovered ? 1.08 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: Card(
            clipBehavior: Clip.antiAlias,
            color: CardBackgroundColor,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: _isHovered ? 8 : 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.asset(
                    state.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset('assets/images/placeholder_destination.jpg', fit: BoxFit.cover);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                  child: Text(
                    state.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: PrimaryTextColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
