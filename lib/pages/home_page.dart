import 'package:flutter/material.dart';
import 'package:food_delivery_app/components/my_drawer.dart';
import 'package:food_delivery_app/components/my_silver_app_bar.dart';
import 'package:food_delivery_app/components/my_tab_bar.dart';
import 'package:food_delivery_app/models/food.dart';
import 'package:food_delivery_app/models/restaurant.dart';
import 'package:food_delivery_app/pages/food_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TextEditingController textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: FoodCategory.values.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void openLocationSearcBox() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: const Text('Ваша локация'),
              content: TextField(
                controller: textController,
                decoration: InputDecoration(hintText: 'Найти адресс'),
              ),
              actions: [
                MaterialButton(
                  onPressed: () {
                    Navigator.pop(context);
                    textController.clear();
                  },
                  child: const Text('Cansel'),
                ),
                MaterialButton(
                    onPressed: () {
                      String newAddress = textController.text;
                      context
                          .read<Restaurant>()
                          .updateDeliveryAddress(newAddress);
                      Navigator.pop(context);
                      textController.clear();
                    },
                    child: const Text('Save')),
              ],
            ));
  }

  List<Food> _filterMenuByCategory(FoodCategory category, List<Food> fullMenu) {
    return fullMenu.where((food) => food.category == category).toList();
  }

  List<Widget> getFoodInThisCategory(List<Food> fullMenu) {
    return FoodCategory.values.map((category) {
      List<Food> categoryMenu = _filterMenuByCategory(category, fullMenu);

      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: categoryMenu.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          final food = categoryMenu[index];
          return _MyFoodTile(
            food: food,
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => FoodPage(food: food)));
            },
          );
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        drawer: const MyDrawer(),
        body: _NestedScrollViewWidget(
          getFoodInThisCategory: getFoodInThisCategory,
          tabController: _tabController,
          openLocationSearcBox: openLocationSearcBox,
        ),
      ),
    );
  }
}

class _NestedScrollViewWidget extends StatelessWidget {
  final TabController tabController;
  final Function() openLocationSearcBox;
  final List<Widget> Function(List<Food>) getFoodInThisCategory;

  const _NestedScrollViewWidget(
      {required this.tabController,
      required this.openLocationSearcBox,
      required this.getFoodInThisCategory});

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
              MySilverAppBar(
                title: MyTabBar(tabController: tabController),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Divider(
                      indent: 25,
                      endIndent: 25,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    _MyCurrentLocation(
                      openLocationSearcBox: openLocationSearcBox,
                    ),
                    const _MyDescriptionBox()
                  ],
                ),
              ),
            ],
        body: Consumer<Restaurant>(
            builder: (context, restaurant, child) => TabBarView(
                controller: tabController,
                children: getFoodInThisCategory(restaurant.menu))));
  }
}

class _MyCurrentLocation extends StatelessWidget {
  const _MyCurrentLocation({required this.openLocationSearcBox});

  final Function() openLocationSearcBox;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25, left: 25, right: 25, top: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Доставить сейчас',
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
          GestureDetector(
            onTap: openLocationSearcBox,
            child: Row(
              children: [
                Consumer<Restaurant>(
                    builder: (context, restaurant, child) => Text(
                          restaurant.deliveryAddress,
                          style: TextStyle(
                              color:
                                  Theme.of(context).colorScheme.inversePrimary,
                              fontWeight: FontWeight.bold),
                        )),
                const Icon(Icons.keyboard_arrow_down)
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _MyDescriptionBox extends StatelessWidget {
  const _MyDescriptionBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 45, left: 25, right: 25, top: 25),
      margin: const EdgeInsets.only(
        left: 25,
        right: 25,
        bottom: 50,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text(
                '400 р',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary),
              ),
              Text(
                'Стоимость доставки',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                '15-30 мин',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary),
              ),
              Text(
                'Время доставки',
                style: TextStyle(color: Theme.of(context).colorScheme.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MyFoodTile extends StatelessWidget {
  final Food food;
  final void Function()? onTap;

  const _MyFoodTile({
    required this.food,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: [
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(food.name),
                    Text(
                      '${food.price}р',
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      food.description,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary),
                    )
                  ],
                )),
                SizedBox(
                    height: 110,
                    width: 150,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        food.imagePath,
                        fit: BoxFit.cover,
                      ),
                    ))
              ],
            ),
          ),
        ),
        Divider(
          color: Theme.of(context).colorScheme.tertiary,
          endIndent: 25,
          indent: 25,
        )
      ],
    );
  }
}
