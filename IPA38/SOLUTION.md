# IPA38 — Headsets

**Original question:** [IPA38.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA38/IPA38.txt)  
**Original Java implementation:** [IPA38.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA38/IPA38.java)  
**C# implementation:** [IPA38.cs](IPA38.cs)

## 1. Problem summary

Create a `HeadSets` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `hname` | `string` | Headset name |
| `brand` | `string` | Brand |
| `price` | `int` | Price |
| `available` | `bool` | Availability status |

Read four headset records and a brand name. Implement two static methods:

1. `findTotalPriceForGivenBrand()`: sum the prices of all headsets matching the requested brand. Brand matching is case-insensitive. Return 0 when no brand matches.
2. `findAvailableHeadsetWithSecondMinPrice()`: identify the headset with the second-lowest price among all headsets. Return that object only if it is available; otherwise return null.

The question guarantees that no two headsets have the same price.

## 2. Important interpretation — second-lowest overall, then availability

The second method does **not** mean "find the second-cheapest available headset."

It means:

1. Find the second-lowest price across the complete headset array.
2. Check whether that particular headset is available.
3. Return it if available; otherwise return null.

For example:

| Headset | Price | Available |
|---|---:|---|
| A | 100 | true |
| B | 200 | false |
| C | 300 | true |
| D | 400 | true |

The second-lowest headset is B at 200. Since B is unavailable, the method returns null. It must not skip B and return C.

This interpretation matches the supplied Java implementation, which sorts all headsets by price and checks the availability of the second array element.

## 3. Method 1 — findTotalPriceForGivenBrand

```csharp
public static int findTotalPriceForGivenBrand(
    HeadSets[] headsets,
    string brand)
```

Logic:

1. Return 0 if the array or brand is null.
2. Initialize the total to 0.
3. Traverse every headset.
4. Compare brand names using `StringComparison.OrdinalIgnoreCase`.
5. Add the price of every matching headset.
6. Return the total.

**Time complexity:** O(n).  
**Extra space:** O(1).

## 4. Method 2 — findAvailableHeadsetWithSecondMinPrice

```csharp
public static HeadSets findAvailableHeadsetWithSecondMinPrice(
    HeadSets[] headsets)
```

The solution finds the two lowest-priced headset objects in one pass:

- `minimum` stores the cheapest headset found so far.
- `secondMinimum` stores the second-cheapest headset found so far.

For each headset:

1. If its price is lower than the current minimum, move the old minimum into second place.
2. Otherwise, if its price is lower than the current second minimum, update second place.
3. After traversing the array, check whether a second minimum exists.
4. Check its availability.
5. Return that object only if it is available; otherwise return null.

The input question guarantees distinct prices, so no tie-breaking rule is needed.

**Time complexity:** O(n).  
**Extra space:** O(1).

The method does not sort or mutate the input array.

## 5. Original sample 1 — dry run

| Headset | Brand | Price | Available |
|---|---|---:|---|
| boAt BassHeads | boAt | 1220 | true |
| Over Ear Wired | boAt | 549 | true |
| In Ear with Mic | JBL | 450 | true |
| Buds 2 Neo | RealMe | 500 | true |

Requested brand = boAt.

**Total price:**

```text
1220 + 549 = 1769
```

**Second-lowest headset:**

- Lowest: In Ear with Mic — 450.
- Second-lowest: Buds 2 Neo — 500.
- Buds 2 Neo is available, so return it.

Expected output:

```text
1769
Buds 2 Neo
500
```

## 6. Original sample 2 — second-lowest headset unavailable

All four headsets are unavailable.

The requested brand is boAt, so its total is:

```text
1220 + 1549 = 2769
```

The second-lowest headset is unavailable, so the method returns null.

Expected output:

```text
2769
No Headsets available
```

## 7. Problems in the previous C# conversion

1. It sorts the original array in place. Sorting is unnecessary for finding the two lowest prices.
2. It directly accesses `h[1]`, which assumes at least two elements and does not handle null/empty input safely.
3. It does not explicitly separate the second-lowest selection from the availability check.
4. The rewrite uses a one-pass two-minimum approach, preserves the input array and handles arrays with fewer than two elements.
5. It removes Java-style Scanner and JavaCompat helpers.

## 8. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Brand differs only by case | Match the brand |
| Brand appears more than once | Sum all matching prices |
| Requested brand does not exist | Return 0 and print the brand no-match message |
| Second-lowest headset is available | Return that headset |
| Second-lowest headset is unavailable | Return null |
| Cheapest headset is unavailable but second-lowest is available | Return the second-lowest headset |
| Second-lowest headset is unavailable but third-lowest is available | Return null |
| Fewer than two headsets exist | Return null |
| Input is not sorted by price | Still identify the correct second-lowest headset |

## 9. Common mistakes

1. Finding the second-lowest available headset instead of checking availability of the second-lowest overall.
2. Checking the availability of the cheapest headset.
3. Sorting by brand instead of price.
4. Returning the price rather than the required `HeadSets` object.
5. Forgetting to sum all headsets of the requested brand.
6. Comparing brands case-sensitively.
7. Accessing the second array element without checking the array length.

## 10. C# concepts used

- Classes, private fields and constructors.
- Getter/setter methods.
- Arrays of objects.
- One-pass minimum and second-minimum tracking.
- Object references and null.
- Case-insensitive string comparison.
- Boolean parsing.
- Returning an object or null.
- Line-based input with `Console.ReadLine()`.

## 11. Verification

The regression suite checks both original samples, case-insensitive brand totals, the unavailable-second-minimum rule, and cases where the cheapest or second-cheapest headset has a different availability status. IPA38 must remain unverified until its .NET 8 build and regression tests complete successfully.
