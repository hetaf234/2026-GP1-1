# Reference data

These files provide dish ingredients and display names for the 121 supported classes.

| File | Purpose |
|---|---|
| `Misbar_Normlized_IngredientsXAllergen.json` | Dish ingredients, recorded allergens, and source evidence |
| `misbar_dish_name_mapping.json` | Classifier keys mapped to display names |
| `approved-hashes.json` | SHA-256 identities for the two data files |

The label matching CSV stays in `backend/label_api/` because its reader uses that location. Runtime assembly copies the dish JSON files into the existing server layout.

## Validation

With backend dependencies installed, run from the repository root:

```sh
python deployment/validate_data.py
```

The validator checks hashes, schemas, and class consistency. Preserve LF line endings; CRLF conversion changes byte-level hashes. Update hashes only after reviewing the actual data change.

Recorded ingredients are recipe possibilities, not proof of what is in a particular photo. Preserve source evidence and existing allergen associations when editing.
