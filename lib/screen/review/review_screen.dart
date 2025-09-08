import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/screen/home/restaurant_card_widget.dart';

import '../../data/model/restaurant.dart';
import '../../provider/restaurant_provider.dart';
import '../../static/restaurant_result_state.dart';

class ReviewScreen extends StatefulWidget {
  final String restaurantId;

  const ReviewScreen({super.key, required this.restaurantId});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  final _nameCtrl = TextEditingController();
  final _reviewCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _reviewCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RestaurantProvider>();
    final detailState = provider.detailState;

    Widget header = const SizedBox.shrink();
    if (detailState is RestaurantLoadedState<Restaurant>) {
      header = RestaurantCard(restaurant: detailState.data, onTap: () {});
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('Add Review')),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                header,
                const SizedBox(height: 16),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _reviewCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Review'),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: Icon(
                      Icons.rate_review_outlined,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.6),
                    ),
                    label: Text(
                      'Add Review',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () async {
                      final name = _nameCtrl.text.trim();
                      final review = _reviewCtrl.text.trim();

                      if (name.isEmpty || review.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Name & review are required'),
                          ),
                        );
                        return;
                      }

                      await context
                          .read<RestaurantProvider>()
                          .postRestaurantReview(
                            widget.restaurantId,
                            name,
                            review,
                          );

                      final state = context
                          .read<RestaurantProvider>()
                          .detailState;
                      if (!mounted) return;
                      if (state is RestaurantErrorState<Restaurant>) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.error)));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Successfully submitted review'),
                          ),
                        );
                        Navigator.pop(context, widget.restaurantId);
                      }
                    },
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
