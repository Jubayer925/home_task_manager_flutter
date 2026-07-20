


import 'package:flutter/material.dart';

class ArticleShimmerList extends StatelessWidget {
  const ArticleShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(2, (index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // user row
                Row(
                  children: [
                    ShimmerBox(height: 32, width: 32, radius: 16),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShimmerBox(height: 10, width: 80),
                        const SizedBox(height: 6),
                        ShimmerBox(height: 8, width: 60),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                ShimmerBox(height: 14, width: double.infinity),
                const SizedBox(height: 6),
                ShimmerBox(height: 14, width: double.infinity),
                const SizedBox(height: 6),
                ShimmerBox(height: 14, width: 200),

                const SizedBox(height: 12),
                ShimmerBox(height: 10, width: 120),
              ],
            ),
          ),
        );
      }),
    );
  }
}


class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;
  final double radius;

  const ShimmerBox({
    super.key,
    required this.height,
    required this.width,
    this.radius = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
