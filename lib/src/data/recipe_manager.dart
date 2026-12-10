import '../models/recipe.dart';

class RecipeManager {
  const RecipeManager();

  static const _recipes = [
    Recipe(
      id: 1,
      name: 'Лосось в соусе терияки',
      duration: 45,
      photo: 'assets/images/salmon.jpg',
    ),
    Recipe(
      id: 2,
      name: 'Поке боул с сыром тофу',
      duration: 30,
      photo: 'assets/images/poke.jpg',
    ),
    Recipe(
      id: 3,
      name: 'Стейк из говядины по-грузински с кукурузой',
      duration: 75,
      photo: 'assets/images/steak.jpg',
    ),
    Recipe(
      id: 4,
      name: 'Тосты с голубикой и бананом',
      duration: 45,
      photo: 'assets/images/toast.jpg',
    ),
    Recipe(
      id: 5,
      name: 'Паста с морепродуктами',
      duration: 25,
      photo: 'assets/images/pasta.jpg',
    ),
    Recipe(
      id: 6,
      name: 'Бургер с двумя котлетами',
      duration: 60,
      photo: 'assets/images/burger.jpg',
    ),
    Recipe(
      id: 7,
      name: 'Пицца Маргарита домашняя',
      duration: 25,
      photo: 'assets/images/pizza.jpg',
    ),
  ];

  List<Recipe> getRecipes() => _recipes;
}
