# IPA26 — Player Average Runs and Grade

**Original question:** [IPA26/IPA26.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA26/IPA26.txt)  
**Original Java implementation:** [IPA26.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA26/IPA26.java)  
**C# implementation:** [IPA26.cs](IPA26.cs)

## 1. Problem summary

Create a `Player2` class with five attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Player ID |
| `name` | `string` | Player name |
| `iccRank` | `int` | ICC rank |
| `matchesPlayed` | `int` | Number of matches played |
| `runsScored` | `int` | Total runs scored |

Read four players and an integer target. The method `findAverageOfRuns()` returns a double array containing each player's average runs, but only for players whose matches played is greater than or equal to the target.

Main converts each average to a grade:
- 80 through 100 inclusive: Grade A.
- 50 up to (but not including) 80: Grade B.
- Otherwise: Grade C.

The upper bound for Grade B is expressed as less than 80 because averages are doubles; this includes fractional averages such as 79.5 in the intended 50–79 band.

## 2. Method contract

```csharp
public static double[] findAverageOfRuns(Player2[] players, int target)
```

For each eligible player:

```text
averageRuns = runsScored / matchesPlayed
```

- Include a player when `matchesPlayed >= target`.
- Calculate a floating-point average, not integer division.
- Preserve the order of the eligible players.
- Return null if no players qualify, matching the source implementation's no-result convention.
- Skip a zero-match player to avoid division by zero. Such a player cannot produce a meaningful average.

## 3. One-pass algorithm

1. Create an empty `List<double>`.
2. Traverse the players array once.
3. Skip null players.
4. Skip players with fewer matches than target.
5. Skip players with zero matches.
6. Divide runs by matches using floating-point arithmetic.
7. Add the average to the list.
8. Return null if no average was collected; otherwise return an array.

## 4. Original sample — dry run

| Player | Matches | Runs | Eligible for target 100? | Average |
|---|---:|---:|---|---:|
| Sachin | 150 | 13,000 | Yes | 86.67 |
| Sehwag | 120 | 10,000 | Yes | 83.33 |
| Dhoni | 110 | 7,000 | Yes | 63.64 |
| Kohli | 57 | 4,400 | No | — |

Grades:
- Sachin: 86.67 → Grade A.
- Sehwag: 83.33 → Grade A.
- Dhoni: 63.64 → Grade B.
- Kohli: excluded because 57 is less than 100.

Expected output:

```text
Grade A
Grade A
Grade B
```

## 5. Important source-code bug corrected

The original Java expression is:

```java
p[i].getRun() / p[i].getMatch()
```

Both values are integers, so Java performs integer division before storing the result in a double. The original C# conversion repeated the same bug.

This rewrite casts the numerator to double before division:

```csharp
(double)player.getRun() / player.getMatch()
```

For example, 7,000 / 110 should be approximately 63.636, not 63. The final grade happens to remain B in this sample, but preserving the actual average is essential for values near grade boundaries.

## 6. Grade boundaries

| Average | Grade |
|---:|---|
| 49.99 | C |
| 50.00 | B |
| 63.636 | B |
| 79.99 | B |
| 80.00 | A |
| 100.00 | A |
| Above 100 | C, following the stated 80–100 Grade A range |

The question describes Grade B as 50 to 79. Because the average is a double, this solution interprets the upper boundary as strictly below 80. This avoids an unintended gap for values such as 79.5.

## 7. Complexity analysis

For `n` players and `k` eligible players:

| Measure | Complexity |
|---|---:|
| Time | O(n) |
| Extra space | O(k) |

Each player is checked once. The list stores one double per eligible player.

## 8. C# concepts used

- Classes, private fields and constructors.
- Getters and setters.
- Arrays of objects and `foreach`.
- `List<double>` and `ToArray()`.
- Returning null when no result exists.
- Explicit numeric conversion with `(double)`.
- Floating-point division.
- If/else-if/else grade classification.

## 9. Common mistakes

1. Using integer division and losing the fractional average.
2. Including a player when matches played is less than target.
3. Comparing target with runs instead of matches.
4. Returning integer averages instead of a double array.
5. Dividing by zero when matches played is zero.
6. Printing a grade for a player who does not meet the target.
7. Returning an empty array when the source expects null.
8. Using `<= 79` for a double average and unintentionally classifying 79.5 as Grade C.
9. Sorting averages, which would break the original player order.
