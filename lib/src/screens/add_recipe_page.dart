import 'package:flutter/material.dart';

import '../data/recipe_manager.dart';
import '../models/ingredient.dart';
import '../models/measure_unit.dart';
import '../models/recipe_step.dart';
import '../widgets/recipe_form_dialogs.dart';

class AddRecipePage extends StatefulWidget {
  const AddRecipePage({super.key, required this.recipeManager});

  final RecipeManager recipeManager;

  @override
  State<AddRecipePage> createState() => _AddRecipePageState();
}

class _AddRecipePageState extends State<AddRecipePage> {
  final _nameFieldKey = GlobalKey<FormFieldState<String>>();
  final _name = TextEditingController();
  final _ingredients = <RecipeIngredient>[];
  final _steps = <RecipeStep>[];

  late final _ingredientCatalog = <int, Ingredient>{
    for (final ingredient in widget.recipeManager.getIngredients())
      ingredient.id: ingredient,
  };
  late final _measureUnits = <int, MeasureUnit>{
    for (final unit in widget.recipeManager.getMeasureUnits()) unit.id: unit,
  };

  bool _submitted = false;
  bool _saving = false;
  String? _saveError;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _editIngredient([int? index]) async {
    final ingredient = await showDialog<RecipeIngredient>(
      context: context,
      builder: (context) => IngredientDialog(
        ingredients: _ingredientCatalog,
        measureUnits: _measureUnits,
        initialIngredient: index == null ? null : _ingredients[index],
      ),
    );
    if (!mounted || ingredient == null) {
      return;
    }

    setState(() {
      if (index == null) {
        _ingredients.add(ingredient);
      } else {
        _ingredients[index] = ingredient;
      }
    });
  }

  Future<void> _editStep([int? index]) async {
    final step = await showDialog<RecipeStep>(
      context: context,
      builder: (context) =>
          RecipeStepDialog(initialStep: index == null ? null : _steps[index]),
    );
    if (!mounted || step == null) {
      return;
    }

    setState(() {
      if (index == null) {
        _steps.add(step);
      } else {
        _steps[index] = step;
      }
    });
  }

  Future<void> _save() async {
    if (_saving) {
      return;
    }

    final hasName = _nameFieldKey.currentState!.validate();
    final canSave = hasName && _ingredients.isNotEmpty && _steps.isNotEmpty;
    setState(() {
      _submitted = true;
      _saving = canSave;
      _saveError = null;
    });

    if (!hasName) {
      await Scrollable.ensureVisible(
        _nameFieldKey.currentContext!,
        duration: const Duration(milliseconds: 200),
      );
      return;
    }
    if (!canSave) {
      return;
    }

    FocusScope.of(context).unfocus();
    try {
      await widget.recipeManager.saveRecipe(
        name: _name.text.trim(),
        ingredients: _ingredients,
        steps: _steps,
      );
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _saveError = 'Не удалось сохранить рецепт. Попробуйте ещё раз.';
        });
      }
      return;
    }

    if (mounted) {
      Navigator.of(context).pop(true);
    }
  }

  Widget _ingredientCard(int index) {
    final entry = _ingredients[index];
    final ingredient = _ingredientCatalog[entry.ingredientId]!;
    final unit = _measureUnits[ingredient.measureUnitId]!;

    return _RecipeEntryCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ingredient.name,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(unit.format(entry.count)),
              ],
            ),
          ),
          _EntryActions(
            onEdit: _saving ? null : () => _editIngredient(index),
            onDelete: _saving
                ? null
                : () => setState(() => _ingredients.removeAt(index)),
          ),
        ],
      ),
    );
  }

  Widget _stepCard(int index) {
    final step = _steps[index];
    final minutes = (step.duration ~/ 60).toString().padLeft(2, '0');
    final seconds = (step.duration % 60).toString().padLeft(2, '0');

    return _RecipeEntryCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            'Шаг ${index + 1}',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(step.name),
          Row(
            children: [
              Expanded(child: Text('$minutes:$seconds')),
              _EntryActions(
                onEdit: _saving ? null : () => _editStep(index),
                onDelete: _saving
                    ? null
                    : () => setState(() => _steps.removeAt(index)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return PopScope(
      canPop: !_saving,
      child: Scaffold(
        backgroundColor: colors.surface,
        appBar: AppBar(
          centerTitle: true,
          elevation: 2,
          backgroundColor: colors.surface,
          title: Text(
            'Новый рецепт',
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.secondary,
            ),
          ),
        ),
        body: SafeArea(
          top: false,
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    TextFormField(
                      key: _nameFieldKey,
                      controller: _name,
                      enabled: !_saving,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Название рецепта',
                      ),
                      autovalidateMode: _submitted
                          ? AutovalidateMode.onUserInteraction
                          : AutovalidateMode.disabled,
                      validator: (value) => (value?.trim().isEmpty ?? true)
                          ? 'Введите название рецепта'
                          : null,
                    ),
                    ColoredBox(
                      color: theme.scaffoldBackgroundColor,
                      child: Placeholder(
                        color: colors.secondary.withValues(alpha: 0.35),
                        strokeWidth: 1,
                        child: SizedBox(
                          height: 214,
                          child: Center(
                            child: ColoredBox(
                              color: theme.scaffoldBackgroundColor,
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  spacing: 8,
                                  children: [
                                    Icon(
                                      Icons.image_outlined,
                                      size: 36,
                                      color: colors.secondary,
                                    ),
                                    Text(
                                      'Фото рецепта',
                                      style: TextStyle(color: colors.secondary),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    _RecipeSection(
                      title: 'Ингредиенты',
                      emptyLabel: 'Нет ингредиентов',
                      errorLabel: _submitted
                          ? 'Добавьте хотя бы один ингредиент'
                          : null,
                      addLabel: 'Добавить ингредиент',
                      onAdd: _saving ? null : _editIngredient,
                      entries: [
                        for (
                          var index = 0;
                          index < _ingredients.length;
                          index++
                        )
                          _ingredientCard(index),
                      ],
                    ),
                    _RecipeSection(
                      title: 'Шаги приготовления',
                      emptyLabel: 'Нет шагов приготовления',
                      errorLabel: _submitted
                          ? 'Добавьте хотя бы один шаг'
                          : null,
                      addLabel: 'Добавить шаг',
                      onAdd: _saving ? null : _editStep,
                      entries: [
                        for (var index = 0; index < _steps.length; index++)
                          _stepCard(index),
                      ],
                    ),
                    if (_saveError case final message?)
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colors.error),
                      ),
                    Center(
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: Text(
                          _saving ? 'Сохраняем…' : 'Сохранить рецепт',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RecipeSection extends StatelessWidget {
  const _RecipeSection({
    required this.title,
    required this.emptyLabel,
    required this.errorLabel,
    required this.addLabel,
    required this.onAdd,
    required this.entries,
  });

  final String title;
  final String emptyLabel;
  final String? errorLabel;
  final String addLabel;
  final VoidCallback? onAdd;
  final List<Widget> entries;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.secondary,
            fontSize: 16,
          ),
        ),
        if (entries.isEmpty)
          Text(
            errorLabel ?? emptyLabel,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: errorLabel == null ? null : theme.colorScheme.error,
            ),
          ),
        ...entries,
        Center(
          child: OutlinedButton(onPressed: onAdd, child: Text(addLabel)),
        ),
      ],
    );
  }
}

class _RecipeEntryCard extends StatelessWidget {
  const _RecipeEntryCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
    decoration: BoxDecoration(
      border: Border.all(color: Theme.of(context).colorScheme.outline),
      borderRadius: BorderRadius.circular(4),
    ),
    child: child,
  );
}

class _EntryActions extends StatelessWidget {
  const _EntryActions({required this.onEdit, required this.onDelete});

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.secondary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          color: color,
          tooltip: 'Редактировать',
          onPressed: onEdit,
          icon: const Icon(Icons.edit_outlined),
        ),
        IconButton(
          color: color,
          tooltip: 'Удалить',
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline),
        ),
      ],
    );
  }
}
