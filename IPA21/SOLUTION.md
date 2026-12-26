# IPA21 — Fruits: Maximum Price by Rating

**Original question:** [IPA21/IPA21.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA21/IPA21.txt)  
**Original Java implementation:** [IPA21.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA21/IPA21.java)  
**C# implementation:** [IPA21.cs](IPA21.cs)

## 1. Problem summary

Create a `Fruits` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `fruitId` | `int` | Fruit identifier |
| `fruitName` | `string` | Fruit name |
| `price` | `int` | Fruit price |
| `rating` | `int` | Fruit rating |

Read four fruit records and an integer rating threshold.

Implement `findMaximumPriceByRating()`. It must return the **complete Fruits object** with the highest price among fruits whose rating is strictly greater than the supplied threshold. Return null if no fruit qualifies.

The main method prints the returned object's ID, or `No such Fruit` when the method returns null.

## 2. Important difference from the Java implementation

The written question requires the method to return a Fruit object (or null). The Java implementation returns an integer ID and uses 0 as a not-found sentinel. This C# solution follows the written method contract and returns a `Fruits` object. Main then prints its ID.

This distinction matters because returning the object preserves all of its data for any caller, rather than throwing away everything except the ID.

## 3. One-pass algorithm

1. Initialize `maximumPricedFruit` to null.
2. Visit each fruit in the array.
3. Ignore null entries.
4. Ignore fruits whose rating is less than or equal to the threshold.
5. If no qualifying fruit has been selected, select the current fruit.
6. Otherwise, replace the selected fruit only if the current price is higher.
7. Return the selected object; if none qualified, return null.

The question states that no two fruits have the same price, so a tie-breaking rule is not required.

## 4. Original sample — dry run

| ID | Fruit | Price | Rating |
|---:|---|---:|---:|
| 555 | Apple | 200 | 5 |
| 777 | Orange | 150 | 4 |
| 333 | Banana | 100 | 4 |
| 888 | Avocado | 250 | 4 |

Threshold rating = 3.

- Apple: 5 > 3, qualifies. Current maximum = 200.
- Orange: 4 > 3, qualifies. Current maximum remains 200.
- Banana: 4 > 3, qualifies. Current maximum remains 200.
- Avocado: 4 > 3, qualifies. Price 250 is higher, so select Avocado.

The selected object has ID 888.

Expected output:

```text
888
```

## 5. No-match behaviour

If no fruit has a rating strictly greater than the supplied threshold, the method returns null and Main prints:

```text
No such Fruit
```

For example, if all fruit ratings are 3 and the threshold is 3, none qualifies. A rating equal to the threshold is not sufficient.

## 6. Important edge cases

- **Strict comparison:** rating must be greater than the threshold, not greater than or equal to it.
- **All qualify:** select the fruit with the highest price across the array.
- **Only one qualifies:** return that fruit.
- **No qualifying fruit:** return null.
- **Null array:** return null safely.
- **Null entries:** skip them safely.
- **Negative threshold:** valid; any fruit with a higher rating qualifies.
- **Negative prices:** the first qualifying fruit is still selected, even if its price is negative; subsequent candidates replace it only when their price is higher.
- **Unique prices:** guaranteed by the question, so no equal-price tie is expected.

## 7. Complexity analysis

For `n` fruits:

| Measure | Complexity |
|---|---:|
| Time | O(n) |
| Extra space | O(1) |

Only one pass is required. The method maintains a reference to the best object found so far and does not create a second array or sort the fruits.

## 8. C# concepts used

- Classes and private fields.
- Parameterized constructors.
- Getters and setters.
- Arrays of objects.
- `foreach` traversal.
- Returning an object reference.
- `null` to represent no result.
- One-pass maximum selection.
- Strict comparison using `>`.

## 9. Common mistakes

1. Returning an integer ID instead of the required Fruits object.
2. Using `rating >= threshold` instead of strict `rating > threshold`.
3. Finding the maximum price among all fruits without checking rating.
4. Initializing maximum price to zero, which fails if all qualifying prices are negative.
5. Returning the first qualifying fruit rather than the highest-priced one.
6. Sorting the array unnecessarily.
7. Returning a default object instead of null when no fruit qualifies.
8. Printing the price instead of the fruit ID.
9. Printing an ID of 0 to represent no match instead of the required message.
