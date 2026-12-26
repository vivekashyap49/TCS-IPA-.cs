# IPA20 — Engine Average Price and Name Search

**Original question:** [IPA20/IPA20.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA20/IPA20.txt)  
**Original Java implementation:** [IPA20.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA20/IPA20.java)  
**C# implementation:** [IPA20.cs](IPA20.cs)

## 1. Problem summary

Create an `Engine` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `engineId` | `int` | Engine identifier |
| `engineName` | `string` | Engine name |
| `engineType` | `string` | Fuel/type category |
| `enginePrice` | `double` | Engine price |

Read four Engine objects, followed by a requested engine type and engine name.

Implement two static methods:

1. `findAvgEnginePriceByType()`: return the average price of engines matching the type, or 0 if none match.
2. `searchEngineByName()`: return all engines matching the name, sorted by ascending ID, or null if none match.

All comparisons must be case-insensitive.

## 2. Method 1 — average price by type

```csharp
public static double findAvgEnginePriceByType(Engine[] engines, string type)
```

- Traverse the array once.
- Compare the type with `StringComparison.OrdinalIgnoreCase`.
- Add each matching price to a `double` total.
- Count the matching engines.
- Return `totalPrice / matchingCount`, or 0 when the count is zero.

**Why double?** The attribute `enginePrice` is a double and the average may contain a fractional part. Converting the average to int would incorrectly discard decimal precision.

## 3. Method 2 — search by engine name

```csharp
public static Engine[] searchEngineByName(Engine[] engines, string name)
```

- Filter engines whose names match without case sensitivity.
- Sort matches by engine ID in ascending order.
- Return the matching array.
- Return null if there are no matches.

LINQ's `Where()`, `OrderBy()` and `ToArray()` express these steps clearly. Since engine IDs are unique as specified, there is no tie-breaking ambiguity.

## 4. Original sample — dry run

Input:

| ID | Name | Type | Price |
|---:|---|---|---:|
| 1001 | Maruti | Diesel | 20000 |
| 1002 | Kia | Pertro | 17000 |
| 1003 | Hyundai | Diesel | 24000 |
| 1000 | Maruti | Petrol | 27500 |

Requested type = Petrol; requested name = Maruti.

**Average by type:** Only ID 1000 has type Petrol. Average = 27500 / 1 = 27500.

**Search by name:** IDs 1001 and 1000 match Maruti. Sort ascending: 1000, 1001.

Expected output:

```text
27500
1000
1001
```

## 5. No-match behaviour

The written question specifies two distinct messages:
- If no engine matches the requested type: `There are no engine with given type`.
- If no engine matches the requested name: `There are no engine with the given name`.

The Java main method prints the first message when the average is zero, but it silently prints nothing when the name search returns null. This rewrite corrects that omission and prints the second message required by the written question.

## 6. Important edge cases

- Type and name comparisons are case-insensitive.
- The average can be fractional; do not cast it to int.
- No matching type returns 0.
- No matching name returns null.
- Name matches must be sorted by ID, not left in input order.
- An empty result must not be printed as an empty list.
- Decimal prices are parsed with invariant culture so the decimal separator is consistent.

**Sentinel caveat:** The question uses 0 to indicate no matching type. If matching engines exist but their average price is exactly 0, Main will display the no-type message. This follows the specified return contract and its `average > 0` printing rule.

## 7. Complexity analysis

Let `n` be the number of engines and `k` the number whose names match.

| Method | Time | Extra space |
|---|---:|---:|
| Average by type | O(n) | O(1) |
| Search by name | O(n + k log k) | O(k) |

The average method scans once. The search filters once and sorts only the matching engines.

## 8. C# concepts used

- Classes, private-set properties and parameterized constructors.
- Arrays of objects and `foreach`.
- `double` arithmetic for an accurate average.
- `StringComparison.OrdinalIgnoreCase`.
- LINQ `Where()`, `OrderBy()` and `ToArray()`.
- Returning arrays or null.
- `CultureInfo.InvariantCulture` for decimal parsing and output.

## 9. Common mistakes

1. Using integer division for the average.
2. Returning an integer average when the method contract requires double.
3. Matching the engine type case-sensitively.
4. Matching the name case-sensitively.
5. Forgetting to sort matching engines by ascending ID.
6. Returning an empty array instead of null.
7. Printing no message when name search returns null.
8. Printing the engine name instead of the engine ID.
9. Sorting all engines rather than only the name matches.
10. Using locale-dependent decimal parsing.
