# Project Quality Thresholds

These are guidelines, not hard limits — but exceeding them should prompt a review.

| Metric | Guideline | Action if exceeded |
|--------|-----------|-------------------|
| File length | 500 lines | Split into focused modules |
| Function/method length | 50 lines | Extract helpers |
| Module exports | 20 public symbols | Re-evaluate module boundary |
| Nesting depth | 4 levels | Flatten with early returns or extract |

When a file or function exceeds these guidelines:
1. Consider whether the code has multiple responsibilities
2. If yes, extract the secondary concern into its own module
3. If no, add a comment explaining why the length is justified