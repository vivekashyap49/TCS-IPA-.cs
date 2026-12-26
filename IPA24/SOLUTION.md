# IPA24 — Inventory Replenishment

**Original question:** [IPA24/IPA24.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA24/IPA24.txt)  
**Original Java implementation:** [IPA24.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA24/IPA24.java)  
**C# implementation:** [IPA24.cs](IPA24.cs)

## 1. Problem summary

Create an `Inventory` class with four attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `inventoryId` | `string` | Inventory identifier |
| `maximumQuantity` | `int` | Maximum stock quantity |
| `currentQuantity` | `int` | Current stock quantity |
| `threshold` | `int` | Replenishment threshold |

Read four inventory objects and an integer limit. Implement `Replenish()` to return all inventory objects whose threshold is less than or equal to the limit.

For each returned item, print its ID and status:
- Threshold > 75: `Critical Filling`
- Threshold from 50 through 75, inclusive: `Moderate Filling`
- Threshold < 50: `Non-Critical Filling`

## 2. Method contract

```csharp
public static Inventory[] Replenish(Inventory[] inventory, int limit)
```

The method must:
1. Examine every inventory object.
2. Include it only when `limit >= threshold`.
3. Preserve the original input order.
4. Return null when no inventory object qualifies, matching the original Java implementation's no-result convention.

The maximum and current quantities are stored as required attributes but are not part of the filter condition.

## 3. One-pass algorithm

1. Create an empty `List<Inventory>`.
2. Traverse the input array once.
3. If the item is non-null and its threshold is less than or equal to the limit, add it.
4. Return null if the list is empty; otherwise return `ToArray()`.

A List is preferable to repeatedly copying a growing array.

## 4. Original sample — dry run

| ID | Maximum | Current | Threshold | Included when limit = 45? |
|---:|---:|---:|---:|---|
| 1 | 100 | 50 | 50 | No |
| 2 | 200 | 60 | 40 | Yes |
| 3 | 150 | 35 | 45 | Yes |
| 4 | 80 | 45 | 40 | Yes |

The returned items are IDs 2, 3 and 4, in input order.

Their statuses:
- ID 2: threshold 40, so Non-Critical Filling.
- ID 3: threshold 45, so Non-Critical Filling.
- ID 4: threshold 40, so Non-Critical Filling.

Expected output:

```text
2 Non-Critical Filling
3 Non-Critical Filling
4 Non-Critical Filling
```

## 5. Source-code issue corrected

The original Java main prints `Critical Falling` when threshold > 75. The written question explicitly requires `Critical Filling`. This C# solution follows the question statement and corrects the typo.

The original Java method repeatedly expands an array using `Arrays.copyOf`. This rewrite uses `List<Inventory>` and converts to an array once.

## 6. Boundary conditions

| Threshold | Status |
|---:|---|
| 49 | Non-Critical Filling |
| 50 | Moderate Filling |
| 75 | Moderate Filling |
| 76 | Critical Filling |

Filtering is separate from classification. An item is printed only if its threshold is also less than or equal to the supplied limit.

For example, with limit 75, an item with threshold 76 is not returned and therefore is not printed, even though its status category would be Critical Filling.

## 7. Complexity analysis

For `n` inventory records and `k` eligible records:

| Measure | Complexity |
|---|---:|
| Time | O(n) |
| Extra space | O(k) |

Each item is checked once, and the list stores only eligible references.

## 8. C# concepts used

- Classes, private fields, constructors, getters and setters.
- Arrays of objects.
- `foreach` loops.
- `List<Inventory>`, `Add()` and `ToArray()`.
- Null checks.
- Inclusive threshold comparison using `<=`.
- If/else-if/else classification.

## 9. Common mistakes

1. Reversing the filter and checking `threshold >= limit`.
2. Excluding an item whose threshold equals the limit.
3. Using `>= 50 && <= 75` correctly for moderate status but forgetting the 50 boundary.
4. Treating 75 as Critical instead of Moderate.
5. Printing `Critical Falling` instead of the required `Critical Filling`.
6. Classifying all four inputs instead of only the returned replenishment list.
7. Sorting the filtered objects when original order should be preserved.
8. Repeatedly resizing arrays rather than using a List.
9. Printing an invented no-result message when the source program prints nothing.
