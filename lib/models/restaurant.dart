import 'package:flutter/material.dart';
import 'package:food_delivery_app/models/cart.dart';
import 'package:food_delivery_app/models/food.dart';
import 'package:collection/collection.dart';
import 'package:intl/intl.dart';

class Restaurant extends ChangeNotifier {
  final List<Food> _menu = [
    Food(
        name: 'Чизбургер',
        description:
            'Сэндвич с мясной котлетой, расплавленным сыром и различными добавками, запеченный в булочке.',
        imagePath: 'images/cheeseburger.png',
        price: 250,
        category: FoodCategory.burgers,
        availableAddons: [
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Бекон', price: 80),
          Addon(name: 'Авокадо', price: 100),
        ]),
    Food(
        name: 'Чикенбургер',
        description:
            'Сэндвич с куриной котлетой, свежими овощами и майонезом, запеченный в булочке.',
        imagePath: 'images/chickenburger.png',
        price: 300,
        category: FoodCategory.burgers,
        availableAddons: [
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Лук кольцами', price: 40),
          Addon(name: 'Грибы', price: 70),
        ]),
    Food(
        name: 'Вегетарианский бургер',
        description:
            'Сэндвич с вегетарианской котлетой, салатом, помидорами и соусом на основе авокадо.',
        imagePath: 'images/veggieburger.png',
        price: 280,
        category: FoodCategory.burgers,
        availableAddons: [
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Гуакамоле', price: 90),
          Addon(name: 'Жареный лук', price: 60),
        ]),
    Food(
        name: 'Беконбургер',
        description:
            'Сэндвич с мясной котлетой, расплавленным сыром и хрустящим беконом.',
        imagePath: 'images/baconburger.png',
        price: 350,
        category: FoodCategory.burgers,
        availableAddons: [
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Острый соус', price: 40),
          Addon(name: 'Грибы', price: 70),
        ]),
    Food(
        name: 'Чизбургер с яйцом',
        description:
            'Классический чизбургер с добавлением жареного яйца на верхней котлете.',
        imagePath: 'images/eggburger.png',
        price: 320,
        category: FoodCategory.burgers,
        availableAddons: [
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Табаско', price: 30),
          Addon(name: 'Картофель фри', price: 100),
        ]),
    Food(
        name: 'Цезарь',
        description:
            'Салат с курицей, листьями салата, пармезаном и хрустящими крутонами, заправленный соусом Цезарь.',
        imagePath: 'images/caesar.png',
        price: 180,
        category: FoodCategory.salads,
        availableAddons: [
          Addon(name: 'Гриль-курица', price: 70),
          Addon(name: 'Дополнительный сыр', price: 50),
          Addon(name: 'Авокадо', price: 90),
        ]),
    Food(
        name: 'Греческий салат',
        description:
            'Салат с огурцами, помидорами, оливками, фетой и красным луком, заправленный оливковым маслом.',
        imagePath: 'images/greeksalad.png',
        price: 220,
        category: FoodCategory.salads,
        availableAddons: [
          Addon(name: 'Оливковое масло', price: 40),
          Addon(name: 'Фалафель', price: 80),
          Addon(name: 'Киноа', price: 100),
        ]),
    Food(
        name: 'Оливье',
        description:
            'Классический русский салат с вареным картофелем, яйцом, зеленым горошком, колбасой и майонезом.',
        imagePath: 'images/olivier.png',
        price: 150,
        category: FoodCategory.salads,
        availableAddons: [
          Addon(name: 'Копченая курица', price: 60),
          Addon(name: 'Огурцы маринованные', price: 40),
          Addon(name: 'Грецкие орехи', price: 50),
        ]),
    Food(
        name: 'Салат с тунцом',
        description:
            'Салат с тунцом, листьями салата, вареными яйцами, оливками и красным луком, заправленный лимонным соусом.',
        imagePath: 'images/tunasalad.png',
        price: 250,
        category: FoodCategory.salads,
        availableAddons: [
          Addon(name: 'Дополнительный тунец', price: 70),
          Addon(name: 'Сыр фета', price: 60),
          Addon(name: 'Авокадо', price: 90),
        ]),
    Food(
        name: 'Салат с курицей и яблоками',
        description:
            'Салат с отварной курицей, яблоками, орехами и зеленью, заправленный нежным йогуртовым соусом.',
        imagePath: 'images/chickenapple.png',
        price: 200,
        category: FoodCategory.salads,
        availableAddons: [
          Addon(name: 'Гриль-курица', price: 70),
          Addon(name: 'Грецкие орехи', price: 50),
          Addon(name: 'Медовый соус', price: 40),
        ]),
    Food(
        name: 'Овощи на гриле',
        description:
            'Ассорти из запеченных на гриле овощей, таких как кабачки, баклажаны и перец.',
        imagePath: 'images/grilled_veggies.png',
        price: 150,
        category: FoodCategory.sides,
        availableAddons: [
          Addon(name: 'Соус Барбекю', price: 30),
          Addon(name: 'Чеснок', price: 20),
        ]),
    Food(
        name: 'Кукуруза в початке',
        description: 'Сваренная на пару кукуруза в початке, поданная с маслом.',
        imagePath: 'images/corn.png',
        price: 130,
        category: FoodCategory.sides,
        availableAddons: [
          Addon(name: 'Масло', price: 20),
          Addon(name: 'Соль', price: 10),
        ]),
    Food(
        name: 'Гренки с чесноком',
        description: 'Хрустящие гренки, приправленные чесноком и зеленью.',
        imagePath: 'images/garlic_bread.png',
        price: 100,
        category: FoodCategory.sides,
        availableAddons: [
          Addon(name: 'Соус для макания', price: 30),
          Addon(name: 'Паприка', price: 10),
        ]),
    Food(
        name: 'Сырные палочки',
        description:
            'Хрустящие палочки с расплавленным сыром внутри, обжаренные до золотистой корочки.',
        imagePath: 'images/cheese_sticks.png',
        price: 180,
        category: FoodCategory.sides,
        availableAddons: [
          Addon(name: 'Томатный соус', price: 30),
          Addon(name: 'Соус Ранч', price: 30),
        ]),
    Food(
        name: 'Картофель фри',
        description:
            'Хрустящий картофель фри, обжаренный до золотистой корочки.',
        imagePath: 'images/fries.png',
        price: 100,
        category: FoodCategory.sides,
        availableAddons: [
          Addon(name: 'Кетчуп', price: 20),
          Addon(name: 'Майонез', price: 20),
          Addon(name: 'Соус Барбекю', price: 30),
        ]),
    Food(
        name: 'Тирамису',
        description:
            'Итальянский десерт из бисквитов, пропитанных кофе, с кремом из маскарпоне и какао-порошком.',
        imagePath: 'images/tiramisu.png',
        price: 200,
        category: FoodCategory.desserts,
        availableAddons: [
          Addon(name: 'Шоколадная стружка', price: 30),
          Addon(name: 'Ягоды', price: 40),
        ]),
    Food(
        name: 'Чизкейк',
        description:
            'Нежный чизкейк с кремовой начинкой и хрустящей корочкой, украшенный ягодами или фруктами.',
        imagePath: 'images/cheesecake.png',
        price: 250,
        category: FoodCategory.desserts,
        availableAddons: [
          Addon(name: 'Шоколадный соус', price: 40),
          Addon(name: 'Свежие ягоды', price: 50),
        ]),
    Food(
        name: 'Мороженое',
        description:
            'Сладкое мороженое на выбор с различными вкусами: ваниль, шоколад, клубника.',
        imagePath: 'images/icecream.png',
        price: 150,
        category: FoodCategory.desserts,
        availableAddons: [
          Addon(name: 'Шоколадный сироп', price: 30),
          Addon(name: 'Орехи', price: 40),
        ]),
    Food(
        name: 'Шоколадный фондан',
        description:
            'Горячий шоколадный десерт с жидкой серединкой, подается с мороженым или ягодами.',
        imagePath: 'images/chocolatefondant.png',
        price: 280,
        category: FoodCategory.desserts,
        availableAddons: [
          Addon(name: 'Мороженое', price: 50),
          Addon(name: 'Ягоды', price: 40),
        ]),
    Food(
        name: 'Павлова',
        description:
            'Десерт из хрустящей меренги, взбитых сливок и свежих фруктов, таких как клубника и киви.',
        imagePath: 'images/pavlova.png',
        price: 220,
        category: FoodCategory.desserts,
        availableAddons: [
          Addon(name: 'Карамельный соус', price: 30),
          Addon(name: 'Шоколад', price: 40),
        ]),
    Food(
        name: 'Кофе эспрессо',
        description:
            'Классический крепкий кофе, приготовленный методом эспрессо.',
        imagePath: 'images/espresso.png',
        price: 100,
        category: FoodCategory.drinks,
        availableAddons: [
          Addon(name: 'Молоко', price: 20),
          Addon(name: 'Сироп ванильный', price: 30),
        ]),
    Food(
        name: 'Латте',
        description:
            'Кофе с молоком, обладающий мягким вкусом и приятной текстурой.',
        imagePath: 'images/latte.png',
        price: 150,
        category: FoodCategory.drinks,
        availableAddons: [
          Addon(name: 'Карамельный сироп', price: 30),
          Addon(name: 'Шоколадный сироп', price: 30),
        ]),
    Food(
        name: 'Смуси из ягод',
        description:
            'Освежающий смуси, приготовленный из свежих ягод, банана и йогурта.',
        imagePath: 'images/berrysmoothie.png',
        price: 180,
        category: FoodCategory.drinks,
        availableAddons: [
          Addon(name: 'Мед', price: 20),
          Addon(name: 'Семена чиа', price: 40),
        ]),
    Food(
        name: 'Фреш из апельсина',
        description:
            'Свежевыжатый сок из апельсинов, освежающий и насыщенный витаминами.',
        imagePath: 'images/orangejuice.png',
        price: 120,
        category: FoodCategory.drinks,
        availableAddons: [
          Addon(name: 'Лед', price: 10),
          Addon(name: 'Мята', price: 20),
        ]),
    Food(
        name: 'Чай зелёный',
        description:
            'Натуральный зелёный чай с легким ароматом и бодрящим вкусом.',
        imagePath: 'images/green_tea.png',
        price: 80,
        category: FoodCategory.drinks,
        availableAddons: [
          Addon(name: 'Мед', price: 20),
          Addon(name: 'Лимон', price: 15),
        ]),
  ];

  final List<CartItem> _cart = [];
  String _deliveryAddress = 'Дмитров, пр. Славы, 34';

  List<Food> get menu => _menu;
  List<CartItem> get cart => _cart;
  String get deliveryAddress => _deliveryAddress;

  void addToCart(Food food, List<Addon> selectedAddon) {
    CartItem? cartItem = _cart.firstWhereOrNull((item) {
      bool isSameFood = item.food == food;
      bool isSameAddons =
          const ListEquality().equals(item.selectedAddons, selectedAddon);

      return isSameFood && isSameAddons;
    });

    if (cartItem != null) {
      cartItem.quantity++;
    } else {
      _cart.add(CartItem(
        food: food,
        selectedAddons: selectedAddon,
      ));
    }

    notifyListeners();
  }

  void removeFromCart(CartItem cartItem) {
    int cartIndex = _cart.indexOf(cartItem);

    if (cartIndex != -1) {
      if (_cart[cartIndex].quantity > 1) {
        _cart[cartIndex].quantity--;
      } else {
        _cart.removeAt(cartIndex);
      }
    }
    notifyListeners();
  }

  int totalPrice() {
    int total = 0;
    for (CartItem cartItem in _cart) {
      int itemTotal = cartItem.food.price;

      for (Addon addon in cartItem.selectedAddons) {
        itemTotal += addon.price;
      }
      total += itemTotal * cartItem.quantity;
    }
    return total;
  }

  int getTotalItemCount() {
    int totalItemCount = 0;
    for (CartItem cartItem in _cart) {
      totalItemCount += cartItem.quantity;
    }
    return totalItemCount;
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  void updateDeliveryAddress(String newAddress) {
    _deliveryAddress = newAddress;
    notifyListeners();
  }

  String displayCartReceipt() {
    final receipt = StringBuffer();
    receipt.writeln('Ваш чек');
    receipt.writeln();

    String formattedDate =
        DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

    receipt.writeln(formattedDate);
    receipt.writeln();
    receipt.writeln('----------------------------');
    for (final cartItem in cart) {
      receipt.writeln(
          '${cartItem.quantity} x ${cartItem.food.name} - ${_formatPrice(cartItem.food.price)}');

      if (cartItem.selectedAddons.isNotEmpty) {
        receipt.writeln('Добавки: ${_formatAddons(cartItem.selectedAddons)}');
      }
      receipt.writeln();
    }
    receipt.writeln('----------------------------');
    receipt.writeln();
    receipt.writeln('Общее количество товара ${getTotalItemCount()}');
    receipt.writeln('Цена: ${_formatPrice(totalPrice())}');
    receipt.writeln();
    receipt.writeln('Доставка по адреcу: $deliveryAddress');
    return receipt.toString();
  }

  String _formatPrice(int price) {
    return '${price.toStringAsFixed(2)}p';
  }

  String _formatAddons(List<Addon> addons) {
    return addons
        .map((addon) => '${addon.name} (${_formatPrice(addon.price)})')
        .join(',');
  }
}
