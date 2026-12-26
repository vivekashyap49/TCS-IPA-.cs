# IPA48 — Validate and Collect Scores

**Original question:** [IPA48.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA48/IPA48.txt)  
**Original Java implementation:** [IPA48.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA48/IPA48.java)  
**C# implementation:** [IPA48.cs](IPA48.cs)

## 1. Problem summary

Read a count followed by that many scores. Validate each score and collect the valid values in their original order.

The required methods are:

```csharp
public static bool ValidateScore(double score)
public static int[] findValidScores(double[] scores)
```

The main method prints the collected values in list format. If no score is valid, it prints:

```text
No valid score found.
```

## 2. What counts as a valid score?

The written rule specifies a score greater than 0 and less than or equal to 100. It also describes the input collection as a list of positive integers.

The original Java method adds an additional integer check:

```java
(int)n == n
```

That distinction matters because Sample Input 2 contains decimal values `0.80` and `0.78`, yet expects no valid score. This C# rewrite preserves that sample behaviour: a valid score must be an integer in the inclusive range 1–100.

| Input value | Valid? | Reason |
|---:|---|---|
| 1 | Yes | Lowest valid integer |
| 100 | Yes | Upper boundary is inclusive |
| 0 | No | Must be greater than zero |
| -10 | No | Not positive |
| 101 | No | Above 100 |
| 0.80 | No | Not an integer |
| 99.5 | No | Not an integer |
| 100.0 | Yes | Numerically an integer and within range |

## 3. Method — ValidateScore

The method checks three conditions:

1. The value is greater than zero.
2. The value is at most 100.
3. The value has no fractional part, checked with `Math.Truncate`.

All conditions must be true.

**Time complexity:** O(1)  
**Extra space:** O(1)

## 4. Method — findValidScores

1. Handle a null or empty input array by returning null.
2. Create a `List<int>` for valid scores.
3. Traverse the input once.
4. Call `ValidateScore` for every value.
5. Add each valid score to the list.
6. Return the list as an array, or null if the list is empty.

The method preserves input order and duplicates. It does not sort or modify the original array.

**Time complexity:** O(n), where n is the number of input scores.  
**Extra space:** O(k), where k is the number of valid scores.

## 5. Original sample 1 — dry run

Input:

```text
5
10
20
101
90
0
```

| Score | Validation | Action |
|---:|---|---|
| 10 | Valid | Keep |
| 20 | Valid | Keep |
| 101 | Invalid | Ignore |
| 90 | Valid | Keep |
| 0 | Invalid | Ignore |

Expected output:

```text
Valid Scores = [10, 20, 90]
```

## 6. Original sample 2 — no valid scores

Input:

```text
8
-100
101
0
.80
101
120
-75
0.78
```

Every value is either outside the permitted range or fractional. The method returns null.

Expected output:

```text
No valid score found.
```

## 7. Important source discrepancies

- The written question and sample output specify `Valid Scores = `; the Java main method prints `Valid scores are = `. This solution follows the written requirement and sample output.
- The Java method returns a formatted String containing the array. The C# method returns an actual `int[]`, which is a more useful representation of the requested list; the main method is responsible for formatting it.
- The Java integer check is retained because the question describes integer scores and Sample 2 expects decimal inputs to be rejected.

## 8. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Empty input array | Return null |
| No valid score | Return null and print the no-score message |
| Score exactly 1 | Keep |
| Score exactly 100 | Keep |
| Score 0 or a negative value | Ignore |
| Score above 100 | Ignore |
| Fractional score | Ignore |
| Duplicate valid scores | Keep every occurrence |
| Valid values in unsorted order | Preserve original order |

## 9. C# concepts used

- Arrays and loops.
- Static methods.
- `List<int>` and `ToArray()`.
- Numeric range checks.
- `Math.Truncate` for integer-value validation.
- `string.Join` for list-style output.
- Invariant-culture numeric parsing.

## 10. Verification

Seven dedicated regression scenarios cover both original samples, inclusive boundaries, fractional rejection, order preservation, duplicates, invalid values and an empty list. The solution is marked verified only after the .NET 8 build and all dedicated IPA48 scenarios pass.
