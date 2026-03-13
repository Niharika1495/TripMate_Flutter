import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/data/places_data.dart';

class PlaceDetailScreen extends StatelessWidget {
  final FamousPlace place;

  const PlaceDetailScreen({super.key, required this.place});

  void _addToTrip(BuildContext context) {
    if (!savedTripPlaces.contains(place)) {
      savedTripPlaces.add(place);
      // Show success confirmation
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${place.name} added to your trip!'),
          backgroundColor: PrimaryGradientStart,
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      // Show failure confirmation
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This place is already in your trip.'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  // A helper function to build a specific detail row
  Widget _buildDetailRow(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FIX: Changed 'PrimaryColor' to 'PrimaryGradientStart'
          Icon(icon, color: PrimaryGradientStart, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: PrimaryTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: SecondaryTextColor,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: Text(place.name, style: const TextStyle(color: PrimaryTextColor)),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Place Image
            ClipRRect(
              borderRadius: BorderRadius.circular(15.0),
              child: Image.asset(
                place.imagePath,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  decoration: BoxDecoration(
                    color: CardBackgroundColor,
                    borderRadius: BorderRadius.circular(15.0),
                  ),
                  child: Center(child: Text('Image for ${place.name} missing.', style: const TextStyle(color: SecondaryTextColor))),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // About the Place (Description)
            const Text(
              'About the Place',
              style: TextStyle(
                color: PrimaryTextColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: SecondaryTextColor),
            Text(
              place.description,
              style: const TextStyle(color: SecondaryTextColor, fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),

            // ------------------------------------
            // NEW SECTION: KEY INFORMATION ADDED HERE
            // ------------------------------------
            const Text(
              'Key Information',
              style: TextStyle(
                color: PrimaryTextColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: SecondaryTextColor),

            // 1. Location
            _buildDetailRow(
              'Location',
              place.location,
              Icons.location_on,
            ),

            // 2. Best Time
            _buildDetailRow(
              'Best Time to Visit',
              place.bestTime,
              Icons.calendar_month,
            ),

            // 3. Specialty
            _buildDetailRow(
              'Specialty',
              place.specialty,
              Icons.star, // Changed icon to a simple star for specialty
            ),

            const SizedBox(height: 40),
            // ------------------------------------

            // "Add to Trip" Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _addToTrip(context),
                icon: const Icon(Icons.bookmark_add, color: Colors.white),
                label: const Text(
                  'Add to Trip',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: PrimaryGradientStart,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
