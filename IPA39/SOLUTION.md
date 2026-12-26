# IPA39 — Vegetables

**Original question:** [IPA39.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA39/IPA39.txt)  
**Original Java implementation:** [IPA39.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA39/IPA39.java)  
**C# implementation:** [IPA39.cs](IPA39.cs)

## 1. Problem summary

Create a `Vegetable` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `VegetableId` | `int` | Unique vegetable ID |
| `VegetableName` | `string` | Vegetable name |
| `Price` | `int` | Price |
| `Rating` | `int` | Rating |

Read four vegetable records and an integer rating threshold. Implement:

```csharp
public static Vegetable findMinimumPriceByRating(
    Vegetable[] vegetables,
    int rating)
```

The method must return the vegetable with the minimum price among those whose rating is **strictly greater than** the supplied threshold. Return null if no vegetable qualifies.

The main method prints the returned vegetable's ID, or:

```text
No such Vegetables
```

The question guarantees that no two vegetables have the same price.

**Source naming note:** The written question calls the model class `Vegetable`, while the supplied Java implementation calls it `Veg`. This rewrite follows the written question and uses `Vegetable`.

## 2. Correct interpretation of the condition

The method has two steps:

1. Filter vegetables where `vegetable.getRating() > rating`.
2. Among only those qualifying vegetables, select the one with the lowest price.

The comparison is strictly greater than. A vegetable whose rating equals the threshold must be excluded.

Do not find the cheapest vegetable first and then check its rating. That can select the wrong result.

## 3. Method — findMinimumPriceByRating

Logic:

1. Return null if the input array is null or empty.
2. Initialize the selected vegetable to null.
3. Traverse every vegetable.
4. Skip null entries and vegetables whose rating is less than or equal to the threshold.
5. If no qualifying vegetable has been selected yet, select the current one.
6. Otherwise, replace the selected vegetable only when the current qualifying vegetable has a lower price.
7. Return the selected object. If no object qualified, it remains null.

The method returns the actual vegetable object, not just its price. The main method then prints that object's ID.

**Time complexity:** O(n), because every vegetable is visited once.  
**Extra space:** O(1), because only one object reference is maintained.

The implementation does not sort the input array and does not create a temporary price array.

## 4. Original sample 1 — dry run

Input records:

| ID | Vegetable | Price | Rating |
|---:|---|---:|---:|
| 1001 | Carrot | 90 | 5 |
| 1002 | Tomato | 40 | 4 |
| 1003 | Bectroot | 80 | 4 |
| 1004 | Onion | 78 | 3 |

Rating threshold = 2.

All four vegetables have a rating greater than 2. Compare their prices:

| ID | Price | Current minimum? |
|---:|---:|---|
| 1001 | 90 | Yes, initially |
| 1002 | 40 | Yes, lower than 90 |
| 1003 | 80 | No, higher than 40 |
| 1004 | 78 | No, higher than 40 |

The minimum price is 40, belonging to Tomato.

Expected output:

```text
1002
```

## 5. Original sample 2 — no qualifying vegetable

The rating threshold is 7. The four ratings are 5, 4, 4 and 3. None is strictly greater than 7.

The method returns null.

Expected output:

```text
No such Vegetables
```

## 6. Additional edge cases

| Scenario | Expected behaviour |
|---|---|
| Rating equals the threshold | Exclude that vegetable |
| Several vegetables qualify | Return the one with the lowest price |
| Cheapest overall vegetable does not qualify | Ignore it and compare only qualifying vegetables |
| Only one vegetable qualifies | Return that vegetable |
| No vegetable qualifies | Return null |
| Input array is null or empty | Return null |
| Qualifying minimum appears last in input | Still return it |
| Input array is not sorted by price | Find the correct minimum without sorting |

The question guarantees distinct prices, so no price-tie rule is required. There is no string-based search in this problem; the general case-insensitive-search note in the question does not affect this numeric filter.

## 7. Problems in the original Java implementation

1. It creates a temporary integer array of qualifying prices.
2. It repeatedly copies that array and sorts it after each qualifying vegetable.
3. It then scans the original vegetable array again to find the object matching the smallest price.
4. This does unnecessary allocation and sorting when a single pass can retain the cheapest qualifying object directly.
5. The Java class is named `Veg`, although the written question names the class `Vegetable`.

The C# rewrite performs the selection in one pass, returns the matching object directly, and follows the class name in the written question.

## 8. Common mistakes

1. Using `rating >= minimumRating` instead of the required strict `rating > minimumRating`.
2. Selecting the minimum price from all vegetables before applying the rating condition.
3. Returning the minimum price instead of the vegetable object.
4. Printing the price instead of the vegetable ID.
5. Sorting the original array unnecessarily.
6. Returning an uninitialized/default object when no vegetable qualifies instead of null.
7. Forgetting to handle the no-match case in `Main`.

## 9. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter/setter methods.
- Arrays of objects.
- `foreach` loops.
- Filtering with a strict comparison.
- Tracking a minimum object in one pass.
- Object references and null.
- Line-based input with `Console.ReadLine()`.
- Invariant-culture integer parsing.

## 10. Verification

The regression suite checks both original samples, strict-threshold exclusion, ignoring a cheaper non-qualifying vegetable, minimum selection independent of input order, and a qualifying minimum at the end of the input. IPA39 must remain unverified until its .NET 8 build and regression tests complete successfully.
