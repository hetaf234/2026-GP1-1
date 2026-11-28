# Dish analysis pipeline

This directory contains the inference source and configuration for prepared-dish analysis.

## Contents

- `src/dish_identifier/`: pipeline, data readers, provider clients, prompts, and schemas.
- `configs/`: pipeline and image-quality settings.
- `nonlinear/`: OOD detector code, configuration, and class metadata.
- `scripts/` and `manual_testing/`: helper modules also used by the model loader.

## Analysis flow

The pipeline checks the image, evaluates quality with Sightengine, verifies the food image with Claude, then runs DINOv2 classification and nonlinear OOD detection. Accepted dishes use reference ingredients and Claude analysis, followed by source fusion and name normalization. The backend matches the resulting allergens to saved user allergies.

## Runtime requirements

The private runtime image supplies trained weights, DINO assets, and the required human-review registry and active references. Missing or stale registry data stops the pipeline. Prompts, schemas, helper modules, and frozen configuration are runtime dependencies and should remain at their existing paths.

See [the runtime guide](../../deployment/README.md) for model-loading checks. A model-loading check does not measure classification accuracy. Reserved OOD final-test data is not part of routine setup.
