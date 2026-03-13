import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/data/places_data.dart';
import 'place_detail_screen.dart';

class FamousPlacesScreen extends StatefulWidget {
  final String stateName;

  const FamousPlacesScreen({super.key, required this.stateName});

  @override
  State<FamousPlacesScreen> createState() => _FamousPlacesScreenState();
}

class _FamousPlacesScreenState extends State<FamousPlacesScreen> {
  late List<FamousPlace> _allStatePlaces;
  List<FamousPlace> _filteredPlaces = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _allStatePlaces = allFamousPlaces
        .where((place) => place.stateName == widget.stateName)
        .toList();
    _filteredPlaces = _allStatePlaces;
  }

  void _filterPlaces(String query) {
    final lowerCaseQuery = query.toLowerCase();
    setState(() {
      _filteredPlaces = _allStatePlaces.where((place) {
        return place.name.toLowerCase().contains(lowerCaseQuery);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Explore ${widget.stateName}',
          style: const TextStyle(
              color: PrimaryTextColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: PrimaryTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Search Bar ---
            AnimatedOpacity(
              opacity: 1.0,
              duration: const Duration(milliseconds: 600),
              child: TextFormField(
                controller: _searchController,
                onChanged: _filterPlaces,
                style: const TextStyle(color: PrimaryTextColor),
                decoration: InputDecoration(
                  hintText: 'Search places in ${widget.stateName}...',
                  hintStyle: const TextStyle(color: SecondaryTextColor),
                  prefixIcon: const Icon(Icons.search, color: SecondaryTextColor),
                  fillColor: CardBackgroundColor,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide:
                    const BorderSide(color: PrimaryGradientEnd, width: 2.0),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- Grid View ---
            _filteredPlaces.isEmpty && _searchController.text.isNotEmpty
                ? const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 50.0),
                child: Text(
                  'No places found matching your search.',
                  style: TextStyle(
                      color: SecondaryTextColor, fontSize: 16),
                ),
              ),
            )
                : GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: _filteredPlaces.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
              itemBuilder: (context, index) {
                final place = _filteredPlaces[index];
                return _HoverZoomCard(place: place);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Hoverable Zoom Card Widget
class _HoverZoomCard extends StatefulWidget {
  final FamousPlace place;

  const _HoverZoomCard({required this.place});

  @override
  State<_HoverZoomCard> createState() => _HoverZoomCardState();
}

class _HoverZoomCardState extends State<_HoverZoomCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PlaceDetailScreen(place: widget.place),
            ),
          );
        },
        child: AnimatedScale(
          scale: _isHovered ? 1.07 : 1.0, // zoom slightly on hover
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: Card(
            clipBehavior: Clip.antiAlias,
            color: CardBackgroundColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            elevation: _isHovered ? 8 : 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.asset(
                    widget.place.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Center(
                        child: Icon(Icons.location_city,
                            size: 50, color: SecondaryTextColor)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    widget.place.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: PrimaryTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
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
