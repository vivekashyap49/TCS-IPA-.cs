# IPA27 — SIM Matching and Sorting

**Original question:** [IPA27/IPA27.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA27/IPA27.txt)  
**Original Java implementation:** [IPA27.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA27/IPA27.java)  
**C# implementation:** [IPA27.cs](IPA27.cs)

## 1. Problem summary

Create a `Sim2` class with five attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | SIM identifier |
| `company` | `string` | Telecom company |
| `balance` | `int` | SIM balance |
| `ratePerSecond` | `double` | Call rate per second |
| `circle` | `string` | Telecom circle |

Read four SIM objects, followed by a search circle and a search rate. The `matchAndSort()` method returns SIM objects that satisfy both conditions:

1. SIM circle matches the requested circle, case-insensitively.
2. Requested search rate is strictly greater than the SIM's rate per second.

Return the matching SIM objects sorted by balance in descending order. Main prints their IDs.

## 2. Method contract

```csharp
public static Sim2[] matchAndSort(
    Sim2[] sims, string searchCircle, double searchRate)
```

- Circle comparison is case-insensitive.
- Rate comparison is strict: `searchRate > sim.getRps()`.
- Sort by balance descending.
- Return the original SIM objects, not newly created copies or only IDs.
- Return null when there are no matches, consistent with the Java method.
- If balances tie, preserve their original input order. The source's swap condition uses strictly less-than, so equal balances are not swapped.

## 3. Algorithm

1. Create an empty `List<Sim2>`.
2. Traverse the input array once.
3. Skip null entries.
4. Compare the SIM circle using `StringComparison.OrdinalIgnoreCase`.
5. Check that the requested rate is strictly greater than the SIM rate.
6. Add objects satisfying both conditions.
7. Return null if no object qualifies.
8. Otherwise sort by balance descending and convert to an array.

The C# implementation uses LINQ's stable `OrderByDescending()`. This keeps equal-balance objects in their original relative order.

## 4. Original sample — dry run

Search circle = `mumbai`; search rate = `3.4`.

| ID | Company | Balance | Rate/sec | Circle | Included? |
|---:|---|---:|---:|---|---|
| 1 | Jio | 430 | 1.32 | Mumbai | Yes |
| 2 | Idea | 320 | 2.26 | Mumbai | Yes |
| 3 | Airtel | 500 | 2.54 | Mumbai | Yes |
| 4 | Vodafone | 640 | 3.21 | Mumbai | Yes |

All four circles match, and all four rates are strictly below 3.4.

Sort by balance descending:

| Order | ID | Balance |
|---:|---:|---:|
| 1 | 4 | 640 |
| 2 | 3 | 500 |
| 3 | 1 | 430 |
| 4 | 2 | 320 |

Expected output:

```text
4
3
1
2
```

## 5. Important conditions and common traps

### Strict rate comparison

The condition is `searchRate > ratePerSecond`, not greater-than-or-equal.

If search rate is 2.54 and a SIM's rate is exactly 2.54, that SIM must be excluded.

### Both conditions must match

A SIM with a lower rate but a different circle must not be included. Likewise, a matching circle alone is insufficient.

### Descending balance order

Use `OrderByDescending()`, not `OrderBy()`. The highest balance must appear first.

### Stable ties

When two matching SIMs have equal balances, preserve their original order. LINQ's `OrderByDescending()` is stable.

### No matching SIM

Return null from the method. Main prints a blank line, preserving the source Java program's no-match output.

## 6. Complexity analysis

For `n` SIM records and `k` matches:

| Measure | Complexity |
|---|---:|
| Filtering | O(n) |
| Sorting | O(k log k) |
| Total | O(n + k log k) |
| Extra space | O(k) |

## 7. C# concepts used

- Classes, private fields, constructors, getters and setters.
- Arrays of objects and `foreach`.
- `List<Sim2>` and `Add()`.
- Case-insensitive string comparison.
- Strict comparison of doubles.
- LINQ's `OrderByDescending()`.
- `ToArray()` and null handling.
- Parsing decimal values using invariant culture.

## 8. Common mistakes

1. Comparing the SIM rate against the search rate in the wrong direction.
2. Using `>=` instead of strict `>`.
3. Matching only the circle and forgetting the rate condition.
4. Comparing circle names case-sensitively.
5. Sorting balances in ascending order.
6. Printing balances instead of SIM IDs.
7. Returning IDs rather than SIM objects.
8. Losing input order when balances are equal.
9. Printing an extra no-match message not required by the source program.
