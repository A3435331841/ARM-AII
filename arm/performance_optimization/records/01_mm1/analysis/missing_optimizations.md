# 01_mm1 Missing Optimizations

1. Loop idiom recognition for zero-fill is missing
2. Strength reduction from affine index arithmetic to pointer increments is insufficient
3. Default codegen path does not preserve enough backend-level register/scheduling gains
4. Branch skeleton in hot loops is still heavier than gcc O2
