import 'package:flutter/material.dart';

class MediaUploadWidget extends StatelessWidget {
  final String initialImageUrl;
  final Function(String url) onImageSelected;

  const MediaUploadWidget({
    super.key,
    required this.initialImageUrl,
    required this.onImageSelected,
  });

  // Mock preset remote image catalog pool for instant frontend emulation
  static final List<String> _mockImages = [
    'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600',
    'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?w=600',
    'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=600',
    'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Campaign Mock Cover",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 8),
        if (initialImageUrl.isNotEmpty)
          Container(
            height: 140,
            width: double.infinity,
            // FIXED: Changed from EdgeInsets.bottom(12) to EdgeInsets.only(bottom: 12)
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: NetworkImage(initialImageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _mockImages.length,
            itemBuilder: (context, idx) {
              final url = _mockImages[idx];
              final isSelected = url == initialImageUrl;
              return GestureDetector(
                onTap: () => onImageSelected(url),
                child: Container(
                  width: 70,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? Colors.deepPurple
                          : Colors.transparent,
                      width: 3,
                    ),
                    image: DecorationImage(
                      image: NetworkImage(url),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
