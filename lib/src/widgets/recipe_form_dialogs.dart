import 'package:flutter/material.dart';

import '../models/ingredient.dart';
import '../models/measure_unit.dart';
import '../models/recipe_step.dart';

class IngredientDialog extends StatefulWidget {
  const IngredientDialog({
    super.key,
    required this.ingredients,
    required this.measureUnits,
    this.initialIngredient,
  });

  final Map<int, Ingredient> ingredients;
  final Map<int, MeasureUnit> measureUnits;
  final RecipeIngredient? initialIngredient;

  @override
  State<IngredientDialog> createState() => _IngredientDialogState();
}

class _IngredientDialogState extends State<IngredientDialog> {
  final _formKey = GlobalKey<FormState>();
  late Ingredient? _ingredient =
      widget.ingredients[widget.initialIngredient?.ingredientId];
  late final _count = TextEditingController(
    text: widget.initialIngredient?.count.toString(),
  );

  @override
  void dispose() {
    _count.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.of(context).pop(
      RecipeIngredient(
        ingredientId: _ingredient!.id,
        count: int.parse(_count.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unit = widget.measureUnits[_ingredient?.measureUnitId];

    return _RecipeFormDialog(
      title: 'Ингредиент',
      formKey: _formKey,
      onSubmit: _submit,
      editing: widget.initialIngredient != null,
      fields: [
        DropdownButtonFormField<Ingredient>(
          initialValue: _ingredient,
          isExpanded: true,
          menuMaxHeight: 320,
          decoration: const InputDecoration(labelText: 'Название ингредиента'),
          items: [
            for (final ingredient in widget.ingredients.values)
              DropdownMenuItem(
                value: ingredient,
                child: Text(ingredient.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (value) => setState(() => _ingredient = value),
          validator: (value) => value == null ? 'Выберите ингредиент' : null,
        ),
        TextFormField(
          controller: _count,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: 'Количество',
            suffixText: unit?.one,
          ),
          validator: (value) {
            final count = int.tryParse(value?.trim() ?? '');
            return count == null || count <= 0
                ? 'Введите целое число больше нуля'
                : null;
          },
          onFieldSubmitted: (_) => _submit(),
        ),
      ],
    );
  }
}

class RecipeStepDialog extends StatefulWidget {
  const RecipeStepDialog({super.key, this.initialStep});

  final RecipeStep? initialStep;

  @override
  State<RecipeStepDialog> createState() => _RecipeStepDialogState();
}

class _RecipeStepDialogState extends State<RecipeStepDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initialStep?.name);
  late final _minutes = TextEditingController(
    text: widget.initialStep == null
        ? null
        : (widget.initialStep!.duration ~/ 60).toString(),
  );
  late final _seconds = TextEditingController(
    text: widget.initialStep == null
        ? null
        : (widget.initialStep!.duration % 60).toString().padLeft(2, '0'),
  );

  @override
  void dispose() {
    _name.dispose();
    _minutes.dispose();
    _seconds.dispose();
    super.dispose();
  }

  int? _parseTime(String? value) {
    final text = value?.trim() ?? '';
    return text.isEmpty ? 0 : int.tryParse(text);
  }

  String? _validateSeconds(String? value) {
    final seconds = _parseTime(value);
    if (seconds == null || seconds < 0 || seconds >= 60) {
      return 'От 0 до 59';
    }
    if (seconds == 0 && _parseTime(_minutes.text) == 0) {
      return 'Укажите время';
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.of(context).pop(
      RecipeStep(
        name: _name.text.trim(),
        duration: _parseTime(_minutes.text)! * 60 + _parseTime(_seconds.text)!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => _RecipeFormDialog(
    title: 'Шаг рецепта',
    formKey: _formKey,
    onSubmit: _submit,
    editing: widget.initialStep != null,
    fields: [
      TextFormField(
        controller: _name,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(labelText: 'Описание шага'),
        minLines: 4,
        maxLines: 6,
        validator: (value) =>
            (value?.trim().isEmpty ?? true) ? 'Введите описание шага' : null,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Text(
            'Длительность шага',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _minutes,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Минуты',
                    hintText: '00',
                  ),
                  validator: (value) {
                    final minutes = _parseTime(value);
                    return minutes == null || minutes < 0 || minutes > 9999
                        ? 'От 0 до 9999'
                        : null;
                  },
                ),
              ),
              Expanded(
                child: TextFormField(
                  controller: _seconds,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    labelText: 'Секунды',
                    hintText: '00',
                  ),
                  validator: _validateSeconds,
                  onFieldSubmitted: (_) => _submit(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class _RecipeFormDialog extends StatelessWidget {
  const _RecipeFormDialog({
    required this.title,
    required this.formKey,
    required this.onSubmit,
    required this.editing,
    required this.fields,
  });

  final String title;
  final GlobalKey<FormState> formKey;
  final VoidCallback onSubmit;
  final bool editing;
  final List<Widget> fields;

  @override
  Widget build(BuildContext context) => Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 394),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              ...fields,
              const SizedBox(height: 8),
              Center(
                child: FilledButton(
                  onPressed: onSubmit,
                  child: Text(editing ? 'Сохранить' : 'Добавить'),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
