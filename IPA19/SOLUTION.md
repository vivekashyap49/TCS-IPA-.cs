# IPA19 — Flower: Minimum Price by Type

**Original question:** [IPA19/IPA19.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA19/IPA19.txt)  
**Original Java implementation:** [IPA19.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA19/IPA19.java)  
**C# implementation:** [IPA19.cs](IPA19.cs)

## 1. Problem summary

Create a `Flower` class with five private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `flowerId` | `int` | Flower identifier |
| `flowerName` | `string` | Flower name |
| `price` | `int` | Flower price |
| `rating` | `int` | Flower rating |
| `type` | `string` | Flower category/type |

Read four Flower objects and a requested type. Implement `findMinPriceByType()` to return the **Flower object** with the minimum price among flowers whose type matches the requested type and whose rating is strictly greater than 3. Return null if no flower qualifies.

The main method prints the returned object's flower ID, or the exact no-match message specified by the question.

## 2. Correct method contract

```csharp
public static Flower findMinPriceByType(Flower[] flowers, string type)
```

The written question explicitly requires a Flower object or null. The supplied Java implementation instead returns an integer ID (0 when no match exists). This C# rewrite follows the written object-return contract, then prints `FlowerId` in Main.

## 3. One-pass algorithm

1. Start with `cheapestFlower = null`.
2. Visit each flower exactly once.
3. Skip null records.
4. Skip flowers whose rating is 3 or below.
5. Skip flowers whose type does not match (case-insensitive).
6. If no candidate has been selected yet, select this flower.
7. Otherwise, replace the selected flower only when the current price is strictly lower.
8. Return the selected Flower object, or null if no candidate was found.

No temporary filtered array or sorting is needed: the question asks only for the minimum-priced object, not a sorted list.

## 4. Original sample 1 — dry run

| ID | Flower | Price | Rating | Type |
|---:|---|---:|---:|---|
| 123 | Yellow trout lilly | 3000 | 5 | ephemerals |
| 345 | snowdrop | 2500 | 4 | ephemerals |
| 321 | Yarrow | 1000 | 4 | perennials |
| 213 | red trillium | 2250 | 4 | ephemerals |

Requested type = `ephemerals`.

- ID 123: type matches, rating 5; current minimum price = 3000.
- ID 345: type matches, rating 4; 2500 is lower, so replace the minimum.
- ID 321: type does not match; ignore it.
- ID 213: type matches, rating 4; 2250 is lower, so replace the minimum.

The selected Flower object is red trillium, ID 213.

Expected output:

```text
213
```

## 5. Original sample 2 — no matching type

Requested type = `Biennial`. None of the four flowers has that type, so the method returns null.

The written question's expected output includes a final period:

```text
There is no flower with given type.
```

The Java main method omits that final period in its print statement, although the question's sample includes it. This C# solution follows the sample output.

## 6. Important boundary and tie cases

- Rating 3 is excluded; rating must be strictly greater than 3.
- A rating of 4 qualifies if the type also matches.
- Type comparison is case-insensitive.
- A cheaper flower of another type must never replace the current answer.
- A flower with a lower rating must never be selected, even if it is cheapest.
- If two qualifying flowers have the same minimum price, the first one in input order is retained.
- If no flower qualifies, return null.
- A null input array or null requested type also returns null safely.

## 7. Complexity analysis

For `n` flowers:

| Measure | Complexity |
|---|---:|
| Time | O(n) |
| Extra space | O(1) |

Each flower is inspected once, and only one reference is maintained. This is more efficient than building a temporary array and scanning it again.

## 8. C# concepts used

- Classes, constructors and object arrays.
- Private-set properties for controlled access to object data.
- Returning an object reference from a method.
- `null` to represent no matching object.
- `foreach` for array traversal.
- `StringComparison.OrdinalIgnoreCase` for case-insensitive matching.
- Short-circuit conditions to skip invalid candidates.
- One-pass minimum selection.

## 9. Common mistakes

1. Returning the ID from the method instead of the required Flower object.
2. Using rating `>= 3` instead of strictly `> 3`.
3. Finding the cheapest flower across all types.
4. Comparing type strings case-sensitively.
5. Sorting the array unnecessarily.
6. Returning the last matching flower rather than the minimum-priced one.
7. Replacing the first minimum when prices are tied, despite no tie-break rule requiring it.
8. Returning a default Flower object instead of null when nothing qualifies.
9. Printing the whole object instead of its FlowerId.
10. Omitting the final period from the sample's no-match output.
