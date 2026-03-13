import 'package:flutter/material.dart';
import 'package:tripmate_app/config/constants.dart';
import 'package:tripmate_app/data/places_data.dart'; // Import savedTripPlaces and place definitions

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  // Function to remove a place and update UI
  void _removeTripPlace(int index) {
    setState(() {
      savedTripPlaces.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Place removed from your trip!'),
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isListEmpty = savedTripPlaces.isEmpty;

    return Scaffold(
      backgroundColor: AppBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'My Trips',
          style: TextStyle(
            color: Colors.white, // White text for contrast
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: PrimaryGradientStart, // 👈 Colored header
        elevation: 4, // Small shadow under AppBar
        automaticallyImplyLeading: false, // 👈 Removes the back arrow
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isListEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.luggage,
                size: 80, color: SecondaryTextColor.withOpacity(0.5)),
            const SizedBox(height: 16),
            const Text(
              'No places added to your trip yet.',
              style: TextStyle(color: SecondaryTextColor, fontSize: 18),
            ),
            const Text(
              'Start exploring and add some places!',
              style: TextStyle(color: SecondaryTextColor, fontSize: 14),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: savedTripPlaces.length,
        itemBuilder: (context, index) {
          final place = savedTripPlaces[index];
          return Card(
            color: CardBackgroundColor,
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  place.imagePath,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(
                        width: 60,
                        height: 60,
                        color: Colors.grey.shade700,
                        child: const Center(
                          child: Icon(Icons.image_not_supported,
                              color: Colors.white, size: 30),
                        ),
                      ),
                ),
              ),
              title: Text(
                place.name,
                style: const TextStyle(
                    color: PrimaryTextColor,
                    fontWeight: FontWeight.bold),
              ),
              subtitle: Text(place.location,
                  style:
                  const TextStyle(color: SecondaryTextColor)),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.redAccent, size: 24),
                onPressed: () => _removeTripPlace(index),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Tapped on ${place.name}'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
