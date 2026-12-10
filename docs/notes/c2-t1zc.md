# C2-T1zc ownership test inputs at the mutual-block bound

The two-function call cycle has two guarded functions. Its first function performs 140 array reads, each with a null check and an index check. Each checked read contributes three steps, three binds and twelve counted nodes. The internal case uses the same reads in a loop with a join. The larger variant of each pair adds one statement. These cases use fewer than 520 statements per block and at most 56 divisor checks. The ownership spec defines the counts and cutoff. [Ownership §7](../ownership.md#7-reasons)

| Shape | Extra statements, accepted / refused | Accepted N | Accepted Q | Accepted P | Weighted sum, accepted / refused |
|---|---:|---:|---:|---:|---:|
| Call cycle, assignments with 64-term expressions | 3 / 4 | 2,117 | 183,209 | 887,108 | 8,366,537 / 8,871,010 |
| Call cycle, increments | 75 / 76 | 2,105 | 250,025 | 882,020 | 8,386,505 / 8,407,026 |
| Call cycle, divisor checks | 55 / 56 | 1,895 | 230,425 | 895,830 | 8,369,865 / 8,398,842 |
| Loop and join, increments | 78 / 79 | 2,126 | 250,049 | 880,070 | 8,383,345 / 8,403,746 |
| Call cycle, 32 functions with four calls each and 120 checked reads | 18 / 19 increments | 2,810 | 150,980 | 584,870 | 8,374,004 / 8,392,017 |

The weighted sum includes J and A, which are 4 and 8 for the two-function cycle and 6 and 18 for the loop and join. The cutoff is 8,388,608. The first three rows pin N, Q and P in the test. The two-function cycle with increments also supplies the pair for the ordinary caller and the marker with its own rejection reasons.

The 32-function cycle has R = 128, J = 4,096 and A = 128. The accepted block has 634 steps. Both variants have three locals per function and no division. The test pins all five measures at the face. The extra increment puts the cycle 3,409 above the cutoff. Omitting any measure would let it pass, since even A contributes 8,192 to the weighted sum.

The standalone definition has the same 140 checked reads, 84 increments and a return. Even before adding signature and return tokens or A, its hypothetical charge as a block would be at least `512 × 2,100 + 505² + 8 × (421 × 2,100) = 8,403,025`. The checker accepts the definition and reports no block.
