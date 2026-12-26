# IPA55 — Average Resort Price by Category

**Question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA55/Question.txt)  
**Java source:** [Solution.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA55/Solution.java)  
**C# source:** [Solution.cs](Solution.cs)

## 1. Required class

Create `Resort` with these attributes and constructor order:

| Attribute | Type |
|---|---|
| `ResortId` | `int` |
| `ResortName` | `string` |
| `Category` | `string` |
| `ResortPrice` | `double` |
| `ResortRating` | `double` |

## 2. Method

```csharp
public static double findAvgPrice(Resort[] resorts, string requestedCategory)
```

A resort qualifies only when:
- Its category matches the requested category, ignoring case.
- Its rating is strictly greater than 4. A rating of exactly 4.0 is excluded.

Return 0 if no resort qualifies; otherwise return total qualifying price divided by the number of qualifying resorts.

## 3. Dry run

| Resort | Category | Price | Rating | Included? |
|---|---|---:|---:|---|
| ABC | 3 star | 5,400.00 | 4.5 | Yes |
| DEF | 5 star | 4,781.45 | 4.0 | No: rating is not greater than 4 |
| GHI | 3 star | 6,235.72 | 4.2 | Yes |
| JKL | 2 star | 7,454.00 | 4.2 | No: category differs |

[
(5400.00 + 6235.72) / 2 = 5817.86
]

The method returns the full `double` value 5817.86. Main displays its integer part to match the supplied sample:

```text
The average price of 3 star:5817
```

## 4. Two source inconsistencies

**No-match message:** The written question says `No such Resort found`, while the Java solution prints `No resorts are available`. This implementation follows the explicit written question requirement: `No such Resort found`.

**Average display:** The question says to print the average "as it is", but the Java solution casts the value to `int`, and the sample displays 5817 rather than 5817.86. This implementation preserves the sample's integer display while keeping the method return value at full precision.

## 5. Edge cases

| Scenario | Expected behavior |
|---|---|
| Rating exactly 4.0 | Excluded |
| Rating 4.0001 | Included if category matches |
| Category differs only by letter case | Included |
| Multiple qualifying resorts | Average all qualifying prices |
| No qualifying resort | Return 0 |
| Null/empty array | Return 0 |
| Null resort entry | Skip |
| Null category | Return 0 |

## 6. Complexity

- **Time:** O(n), one pass through the resort array.
- **Extra space:** O(1), excluding the input array.

## 7. C# concepts

Uses classes, parameterized constructors, properties, arrays of objects, `double.Parse` with invariant culture, case-insensitive string comparison, and a running sum/count average.
