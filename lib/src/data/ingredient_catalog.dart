import '../models/ingredient.dart';
import '../models/measure_unit.dart';

const ingredientCatalog = <Ingredient>[
  Ingredient(id: 1, name: 'Соевый соус', caloriesForUnit: 9, measureUnitId: 3),
  Ingredient(id: 2, name: 'Вода', caloriesForUnit: 0, measureUnitId: 2),
  Ingredient(id: 3, name: 'Мёд', caloriesForUnit: 64, measureUnitId: 3),
  Ingredient(
    id: 4,
    name: 'Куриное филе',
    caloriesForUnit: 1.65,
    measureUnitId: 1,
  ),
  Ingredient(
    id: 5,
    name: 'Филе лосося',
    caloriesForUnit: 2.08,
    measureUnitId: 1,
  ),
  Ingredient(
    id: 6,
    name: 'Оливковое масло',
    caloriesForUnit: 40,
    measureUnitId: 4,
  ),
  Ingredient(id: 7, name: 'Помидор', caloriesForUnit: 22, measureUnitId: 5),
  Ingredient(id: 8, name: 'Яйцо', caloriesForUnit: 72, measureUnitId: 5),
  Ingredient(id: 9, name: 'Мука', caloriesForUnit: 3.64, measureUnitId: 1),
  Ingredient(id: 10, name: 'Соль', caloriesForUnit: 0, measureUnitId: 4),
];

const measureUnitCatalog = <MeasureUnit>[
  MeasureUnit(id: 1, one: 'грамм', few: 'грамма', many: 'граммов'),
  MeasureUnit(id: 2, one: 'мл', few: 'мл', many: 'мл'),
  MeasureUnit(id: 3, one: 'ст. ложка', few: 'ст. ложки', many: 'ст. ложек'),
  MeasureUnit(id: 4, one: 'ч. ложка', few: 'ч. ложки', many: 'ч. ложек'),
  MeasureUnit(id: 5, one: 'шт.', few: 'шт.', many: 'шт.'),
];
