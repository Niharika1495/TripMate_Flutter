import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
// IMPORTANT: Import the data model so you can use FamousPlace
import '../../data/places_data.dart';


class DetailsScreen extends StatelessWidget {
  // 1. Now requires the full FamousPlace object
  final FamousPlace place;

  const DetailsScreen({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Use the actual place name from the object
        title: Text(place.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image Area (Using the object's path) ---
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: CardBackgroundColor,
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.all(16.0),
              alignment: Alignment.center,
              // Note: You should replace this placeholder with an Image.asset widget
              // using place.imagePath once you fix your asset loading issues.
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.image, size: 50, color: SecondaryTextColor),
                  const SizedBox(height: 10),
                  Text('Image Placeholder for ${place.name}', style: TextStyle(color: SecondaryTextColor)),
                ],
              ),
            ),

            // --- 'About the Place' Heading and Description ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'About ${place.name}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                // 2. Use the actual description from the object
                place.description,
                style: const TextStyle(color: SecondaryTextColor, fontSize: 16),
              ),
            ),

            // --- NEW: Dynamic Info Sections (Location, Time, Specialty) ---
            const SizedBox(height: 20),

            // Displays LOCATION using the helper function
            _buildInfoSection(context, 'Location', place.location),

            // Displays BEST TIME TO VISIT
            _buildInfoSection(context, 'Best Time to Visit', place.bestTime),

            // Displays KEY SPECIALTY
            _buildInfoSection(context, 'Key Specialty', place.specialty),

            // --- Key Features (Example) ---
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 10.0),
              child: Text(
                'Key Attractions',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            _buildFeatureTile(context, Icons.camera_alt, 'Famous Landmarks'),
            _buildFeatureTile(context, Icons.restaurant, 'Local Cuisine'),
            _buildFeatureTile(context, Icons.people, 'Community Events'),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // Helper Widget to format and display the info fields
  Widget _buildInfoSection(BuildContext context, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title (e.g., 'Location')
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 178, 178, 178), // Light gray for label
            ),
          ),
          const SizedBox(height: 4),
          // Value (The actual data, e.g., 'Tirupati, Chittoor District')
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              color: PrimaryTextColor, // White or light color for value
            ),
          ),
          // Divider for separation
          Divider(color: SecondaryTextColor.withOpacity(0.3), height: 20, thickness: 1),
        ],
      ),
    );
  }

  Widget _buildFeatureTile(BuildContext context, IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: PrimaryGradientEnd),
        title: Text(title, style: const TextStyle(color: PrimaryTextColor)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: SecondaryTextColor),
      ),
    );
  }
}