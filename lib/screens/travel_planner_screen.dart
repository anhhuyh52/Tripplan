import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import '../models/place_result.dart';

class TravelPlannerScreen extends StatefulWidget {
  const TravelPlannerScreen({super.key});

  @override
  State<TravelPlannerScreen> createState() => _TravelPlannerScreenState();
}

class _TravelPlannerScreenState extends State<TravelPlannerScreen> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  // State variables
  List<LatLng> _itinerary = [];
  List<PlaceResult> _searchResults = [];
  bool _isLoadingSearch = false;
  double _totalDistanceKm = 0.0;

  // Haversine distance calculator provided by latlong2
  final Distance _distanceCalculator = const Distance();

  @override
  void dispose() {
    _searchController.dispose();
    _mapController.dispose();
    super.dispose();
  }

  // Calculates the total distance connecting all markers in order
  void _recalculateDistance() {
    double distance = 0.0;
    if (_itinerary.length > 1) {
      for (int i = 0; i < _itinerary.length - 1; i++) {
        distance += _distanceCalculator.as(
          LengthUnit.Kilometer,
          _itinerary[i],
          _itinerary[i + 1],
        );
      }
    }
    setState(() {
      _totalDistanceKm = distance;
    });
  }

  // Add a stop to the itinerary
  void _addStop(LatLng point) {
    setState(() {
      _itinerary.add(point);
      _searchResults.clear(); // Clear search results on selection
      _searchController.clear();
    });
    _recalculateDistance();
  }

  // Remove a stop from the itinerary
  void _removeStop(int index) {
    setState(() {
      _itinerary.removeAt(index);
    });
    _recalculateDistance();
  }

  // Call OSM Nominatim API to search for places
  Future<void> _searchPlaces(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _searchResults.clear());
      return;
    }

    setState(() {
      _isLoadingSearch = true;
    });

    try {
      final Uri url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5',
      );

      final response = await http.get(
        url,
        headers: {
          // Nominatim requires a user-agent to prevent abuse
          'User-Agent': 'FlutterTravelPlannerApp/1.0',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _searchResults = data
              .map((json) => PlaceResult.fromJson(json))
              .toList();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Search failed: $e')));
      }
    } finally {
      setState(() {
        _isLoadingSearch = false;
      });
    }
  }

  // Move camera to a specific coordinate
  void _moveToLocation(LatLng location) {
    _mapController.move(location, 13.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Itinerary Builder',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear Itinerary',
            onPressed: () {
              setState(() {
                _itinerary.clear();
                _totalDistanceKm = 0.0;
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          // 1. The Map Layer
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: const LatLng(48.8566, 2.3522), // Default to Paris
              initialZoom: 5.0,
              onTap: (tapPosition, point) => _addStop(point),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.travel_planner',
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _itinerary,
                    strokeWidth: 4.0,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
              MarkerLayer(
                markers: _itinerary.asMap().entries.map((entry) {
                  int index = entry.key;
                  LatLng point = entry.value;
                  return Marker(
                    point: point,
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () {
                        // Show tooltip or delete on tap
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: Text('Stop ${index + 1}'),
                            content: const Text(
                              'Do you want to remove this stop from your itinerary?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () {
                                  _removeStop(index);
                                  Navigator.pop(ctx);
                                },
                                child: const Text('Remove'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.location_pin,
                            color: Theme.of(context).colorScheme.error,
                            size: 40,
                          ),
                          Positioned(
                            top: 6,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          // 2. Search Bar & Results Layer
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Column(
              children: [
                SearchBar(
                  controller: _searchController,
                  hintText: 'Search destinations...',
                  leading: const Icon(Icons.search),
                  trailing: [
                    if (_isLoadingSearch)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    else if (_searchController.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchResults.clear());
                        },
                      ),
                  ],
                  onSubmitted: _searchPlaces,
                  onChanged: (val) {
                    if (val.isEmpty) setState(() => _searchResults.clear());
                  },
                ),
                if (_searchResults.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    constraints: const BoxConstraints(maxHeight: 250),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      separatorBuilder: (context, index) =>
                          const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final place = _searchResults[index];
                        return ListTile(
                          leading: const Icon(Icons.place, color: Colors.grey),
                          title: Text(
                            place.displayName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 14),
                          ),
                          onTap: () {
                            final latLng = LatLng(place.lat, place.lon);
                            _moveToLocation(latLng);
                            _addStop(latLng);
                            // Unfocus keyboard
                            FocusScope.of(context).unfocus();
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),

      // 3. Bottom Itinerary Panel
      bottomNavigationBar: SafeArea(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: _itinerary.isEmpty ? 0 : 200,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Panel Handle and Distance Summary
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Trip',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${_totalDistanceKm.toStringAsFixed(1)} km',
                        style: TextStyle(
                          color: Theme.of(
                            context,
                          ).colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              // Horizontal list of stops
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _itinerary.length,
                  itemBuilder: (context, index) {
                    return Container(
                      width: 120,
                      margin: const EdgeInsets.only(
                        right: 12,
                        bottom: 16,
                        top: 8,
                      ),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.location_pin,
                                size: 16,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Stop ${index + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Lat: ${_itinerary[index].latitude.toStringAsFixed(2)}\nLon: ${_itinerary[index].longitude.toStringAsFixed(2)}',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _itinerary.isEmpty
          ? FloatingActionButton.extended(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Tap anywhere on the map or use search to add stops!',
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.touch_app),
              label: const Text('Tap to add stops'),
            )
          : null,
    );
  }
}
