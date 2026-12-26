# IPA02 — Footwear

**Original question:** [IPA2/Footwear.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA2/Footwear.txt)  
**C# implementation:** [footwearProgram.cs](footwearProgram.cs)

## 1. What the program must do

The input contains five footwear records. Each record stores an ID, brand name, footwear type and price. The program then reads a footwear type and a brand name and performs two independent searches:

1. Count how many records have the requested footwear type.
2. Return the second footwear object, by descending price, among records whose brand name matches the requested brand.

Both searches are case-insensitive.

## 2. Approach A — Count by footwear type

1. Initialize `count = 0`.
2. Visit each footwear record once.
3. Compare its type with the requested type using `StringComparison.OrdinalIgnoreCase`.
4. Increment the count for every match.
5. Return the count. A zero count makes the main method print `Footwear not available`.

## 3. Approach B — Second-highest price by brand

A common mistake is to return the first record whose brand matches. That does not solve the question: the matching records must be ranked by price.

This implementation finds the two highest-ranked matching objects in one pass. It maintains two references:

- `highestPriced`: the highest-priced matching object seen so far.
- `secondHighestPriced`: the second object in descending price order seen so far.

For every matching brand record:

1. If its price is greater than the current highest, move the old highest into second place and make the current record the highest.
2. Otherwise, if it outranks the current second place, make it the second-highest object.
3. Ignore records that do not change either position.

If fewer than two records match the brand, the second reference remains `null`.

## 4. Dry run — original sample

Requested type: `Running shoes`  
Requested brand: `reebok`

| ID | Brand | Type | Price |
|---:|---|---|---:|
| 100 | Sketchers | sneekers | 12345 |
| 103 | Puma | running shoes | 10099 |
| 102 | reebok | Running shoes | 5667 |
| 101 | Reebok | running shoes | 5656 |
| 99 | reebok | floaters | 5666 |

**Count by type**

Three records have type `Running shoes` (case-insensitive): IDs 103, 102 and 101.

**Second-highest object by brand**

The brand-matching records in input order are:

1. ID 102 — 5667: highest
2. ID 101 — 5656: current second
3. ID 99 — 5666: moves into second place

The returned object is ID 99, brand `reebok`, price 5666.

Expected output:

```text
3
99
reebok
5666
```

## 5. Complexity analysis

Let (n) be the number of footwear records.

| Method | Time | Extra space |
|---|---:|---:|
| `GetCountByType` | (O(n)) | (O(1)) |
| `GetSecondHighestPriceByBrand` | (O(n)) | (O(1)) |

Both methods scan the array once. The second method does not need to sort or create another array.

## 6. C# concepts used

- **Class and constructor:** `Footwear` represents one record.
- **Properties:** `get; set;` provides the required accessors with private backing fields.
- **Array:** Stores the five input objects.
- **foreach:** Visits each object without manual index management.
- **StringComparison.OrdinalIgnoreCase:** Makes both searches case-insensitive.
- **Two-reference single-pass technique:** Tracks the best and second-best matching objects without sorting.

## 7. Assumption about ties

The question says “second highest footwear object” but does not say “second distinct highest price”. Therefore, this solution returns the second object in descending order, even if its price equals the highest price. Equal-price records retain their original input order.

For example, if two matching records both cost 500, the second one in the input is ranked second and can be returned. If the intended requirement is the second **distinct** price, the comparison rule must be changed.

## 8. Edge cases to verify

- Type and brand match despite different letter casing.
- No record matches the requested type.
- No record matches the requested brand.
- Only one record matches the requested brand; no second object exists, so return `null`.
- A requested type is absent while the requested brand has at least two records; the two methods must still produce independent results.
- Two matching brand records have the same price; input order breaks the tie.
