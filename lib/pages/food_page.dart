import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/my_button.dart';
import 'package:food_delivery_app/models/food.dart';
import 'package:food_delivery_app/models/restaurant.dart';
import 'package:provider/provider.dart';

class FoodPage extends StatefulWidget {
  final Food food;
  final Map<Addon, bool> selectedAddons = {};

  FoodPage({super.key, required this.food}) {
    for (Addon addon in food.availableAddons) {
      selectedAddons[addon] = false;
    }
  }

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  void addToCart(Food food, Map<Addon, bool> selectedAddons) {
    Navigator.of(context).pop();
    List<Addon> currentlySelectedAddons = [];
    for (Addon addon in widget.food.availableAddons) {
      if (widget.selectedAddons[addon] == true) {
        currentlySelectedAddons.add(addon);
      }
    }
    context.read<Restaurant>().addToCart(food, currentlySelectedAddons);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                _FoodDetails(food: widget.food),
                _AddonsList(
                    food: widget.food,
                    selectedAddons: widget.selectedAddons,
                    onAddonChanged: (addon, value) {
                      setState(() {
                        widget.selectedAddons[addon] = value;
                      });
                    }),
                _AddToCartButton(
                    onTap: () => addToCart(widget.food, widget.selectedAddons))
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
        )
      ],
    );
  }
}

class _FoodDetails extends StatelessWidget {
  final Food food;

  const _FoodDetails({required this.food});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 350,
          width: screenWidth,
          child: Image.asset(food.imagePath, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(food.name,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              Text(
                '${food.price}р',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary),
              ),
              Text(
                food.description,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.inversePrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AddonsList extends StatelessWidget {
  final Food food;
  final Map<Addon, bool> selectedAddons;
  final Function(Addon, bool) onAddonChanged;

  const _AddonsList({
    required this.food,
    required this.selectedAddons,
    required this.onAddonChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Добавки',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                  color: Theme.of(context).colorScheme.inversePrimary),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 0),
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: food.availableAddons.length,
              itemBuilder: (context, index) {
                Addon addon = food.availableAddons[index];
                return CheckboxListTile(
                  title: Text(addon.name),
                  subtitle: Text('${addon.price}р'),
                  value: selectedAddons[addon],
                  onChanged: (bool? value) =>
                      onAddonChanged(addon, value ?? false),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddToCartButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25.0),
      child: MyButton(text: 'Добавить', onTap: onTap),
    );
  }
}
