# IPA51 — Least-Rated Beach by Name and Cost

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA51/Question.txt)  
**Original Java implementation:** [Answer.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA51/Answer.java)  
**C# implementation:** [Answer.cs](Answer.cs)

## 1. Problem summary

Read four Beach objects. Each Beach has:

| Field | Type |
|---|---|
| `id` | `int` |
| `name` | `string` |
| `rating` | `int` |
| `cost` | `int` |

Find the minimum rating among beaches whose name matches the requested name without considering letter case and whose cost is strictly greater than the supplied threshold.

Return 0 when no eligible beach exists. The main method prints `No beach found` when the result is 0.

## 2. Filtering conditions

A beach is eligible only when both conditions are true:

1. Name matches using `StringComparison.OrdinalIgnoreCase`.
2. Cost is strictly greater than the threshold.

The cost comparison is strict:

[
\text{beach cost} > \text{minimum cost}
]

A beach whose cost equals the threshold must be excluded.

## 3. Method — findLeastRatingWithName

1. Return 0 if the array is null/empty or the requested name is null.
2. Initialize a `found` flag and a minimum rating.
3. Traverse the array once.
4. Skip null Beach entries.
5. Check the name case-insensitively.
6. Skip the beach if its cost is less than or equal to the threshold.
7. Update the minimum rating when the first eligible beach is found or a lower rating appears.
8. Return the minimum rating, or 0 if no beach qualified.

**Time complexity:** O(n)  
**Extra space:** O(1)

The implementation avoids creating a temporary rating array and repeatedly sorting it as the Java code does.

## 4. Original sample — dry run

| ID | Name | Rating | Cost |
|---:|---|---:|---:|
| 1001 | Puri | 3 | 8,600 |
| 1002 | Digha | 5 | 6,200 |
| 1003 | Digha | 3 | 4,000 |
| 1004 | Digha | 4 | 5,500 |

Requested name: `digha`  
Minimum cost: 5,000

- ID 1002 qualifies: name matches and 6,200 > 5,000; rating 5.
- ID 1003 is excluded because 4,000 is not greater than 5,000.
- ID 1004 qualifies: 5,500 > 5,000; rating 4.
- The minimum eligible rating is 4.

Expected output:

```text
4
```

## 5. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Name differs only by case | Match |
| Cost equals threshold | Exclude |
| Cost below threshold | Exclude |
| Several eligible beaches | Return the minimum rating |
| Lowest rating appears last | Still return it |
| No matching name | Return 0 |
| Matching name but no cost above threshold | Return 0 |
| Null/empty array | Return 0 |
| Null Beach entries | Skip safely |

## 6. Important source notes

- The written question says "two static methods" but specifies only one: `findLeastRatingWithName`. The C# solution implements the one defined method.
- The source Java implementation creates an array and sorts it after each match. A one-pass minimum calculation is simpler and runs in O(n).
- The problem uses 0 as the no-result sentinel. If a qualifying beach can legitimately have rating 0, that value is indistinguishable from no match; the main method follows the specified output rule.

## 7. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter and setter methods.
- Arrays of objects.
- One-pass minimum selection.
- Case-insensitive string comparison.
- Invariant-culture integer parsing.

## 8. Verification

Five dedicated regression scenarios cover the original sample, case-insensitive matching, the strict cost boundary, minimum selection independent of input order, and no-match behaviour. The solution is marked verified only after the .NET 8 build and all dedicated IPA51 scenarios pass.
