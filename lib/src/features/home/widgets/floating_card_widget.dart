import 'dart:ui';
import 'package:cityapp/src/features/home/models/city_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FloatingInfoCard extends StatelessWidget {
  final CityModel? cityData;
  final VoidCallback onShowMapBosilganda;
  const FloatingInfoCard(
      {super.key, this.cityData, required this.onShowMapBosilganda});

  @override
  Widget build(BuildContext context) {
    if (cityData == null && (cityData?.data != null && cityData!.data.isEmpty))
      return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85),
            border: Border.all(color: Colors.white.withOpacity(0.5)),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    cityData!.data.isEmpty
                        ? ""
                        : cityData?.data.first.name ?? '',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: CupertinoColors.activeBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      cityData!.data.isEmpty
                          ? ""
                          : cityData?.data.first.countryCode ?? '',
                      style: const TextStyle(
                        color: CupertinoColors.activeBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 16),
              _buildDataRow(
                  CupertinoIcons.location,
                  'Latitude',
                  cityData!.data.isEmpty
                      ? ""
                      : cityData?.data.first.latitude ?? ''),
              const SizedBox(height: 8),
              _buildDataRow(
                  CupertinoIcons.location,
                  'Longitude',
                  cityData!.data.isEmpty
                      ? ""
                      : cityData?.data.first.longitude ?? ''),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(16),
                  onPressed:
                      onShowMapBosilganda, 
                  child: const Text('Show on Map',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: CupertinoColors.systemGrey),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style:
              const TextStyle(color: CupertinoColors.systemGrey, fontSize: 15),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ],
    );
  }
}