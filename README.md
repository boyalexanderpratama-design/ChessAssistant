# Engine integration

## Stockfish 18
1. Pin the official Stockfish repository to the `sf_18` tag/commit.
2. Build for `arm64-apple-ios` using the iPhoneOS SDK and an iOS-compatible build configuration.
3. Prefer integrating Stockfish's search/UCI code behind a C ABI (`engine_create`, `engine_set_option`, `engine_set_position`, `engine_go`, `engine_stop`, `engine_read_output`).
4. Test UCI handshake, legal position parsing, stop behavior, multi-PV, and memory use on a physical device.

A static archive alone is not an executable UCI engine. The app needs a native bridge and a safe output/event interface.

## Maia
Keep Maia optional and separate. Verify the model's license, input/output tensor schema, Core ML deployment compatibility, and required auxiliary files. The model package should be supplied as a protected release asset or a controlled repository artifact, not assumed to exist in every fork.

## Game Review scoring
Store evaluations from a consistent side-to-move or White perspective. Normalize before calculating centipawn loss. Mate scores need separate handling. Classification thresholds should be configurable and calibrated; do not claim Chess.com-equivalent labels without validating the methodology.
