import 'package:flutter/material.dart';
import 'package:restaurant_app/data/model/restaurant.dart';

import '../../utils/navigation_route.dart';

class BodyOfDetailScreenWidget extends StatelessWidget {
  final Restaurant restaurant;

  const BodyOfDetailScreenWidget({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'restaurant-img-${restaurant.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    'https://restaurant-api.dicoding.dev/images/medium/${restaurant.pictureId}',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        key: const Key("restaurant_name"),
                        restaurant.name,
                        style: textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        key: const Key("restaurant_address"),
                        restaurant.address,
                        style: textTheme.labelLarge,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(restaurant.city, style: textTheme.labelMedium),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 6),
                    Text(
                      restaurant.rating.toStringAsFixed(1),
                      style: textTheme.titleMedium,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (restaurant.categories.isNotEmpty) ...[
              Text('Categories', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: restaurant.categories
                    .map((categori) => Chip(label: Text(categori.name)))
                    .toList(),
              ),
              const SizedBox(height: 20),
            ],
            Text(
              restaurant.description,
              style: textTheme.bodyLarge,
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 20),
            Text('Foods', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: restaurant.menu.foods.length,
                itemBuilder: (_, index) {
                  final item = restaurant.menu.foods[index].name;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == restaurant.menu.foods.length - 1 ? 0 : 8,
                    ),
                    child: Chip(label: Text(item)),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text('Drinks', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: restaurant.menu.drinks.length,
                itemBuilder: (_, index) {
                  final item = restaurant.menu.drinks[index].name;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == restaurant.menu.drinks.length - 1
                          ? 0
                          : 8,
                    ),
                    child: Chip(label: Text(item)),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text('Customer Reviews', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: restaurant.customerReview.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, index) {
                final review = restaurant.customerReview[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(review.name, style: textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(review.review),
                        const SizedBox(height: 6),
                        Text(review.date, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  NavigationRoute.reviewRoute.name,
                  arguments: restaurant.id,
                );
              },
              icon: Icon(
                Icons.rate_review_outlined,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              label: Text('Add Review', style: textTheme.bodyMedium),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
