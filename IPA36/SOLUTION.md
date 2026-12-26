# IPA36 — Mobile Details

**Original question:** [Mobile.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA36/Mobile.txt)  
**Original Java implementation:** [Mobile.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA36/Mobile.java)  
**C# implementation:** [Mobile.cs](Mobile.cs)

## 1. Problem summary

Create a `MobileDetails` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Mobile ID |
| `price` | `int` | Mobile price |
| `brand` | `string` | Mobile brand |
| `isFlagShip` | `bool` | Whether the mobile is a flagship model |

Read five mobile records and a brand name. Implement two static methods:

1. `getTotalPrice()`: return the sum of prices of all mobiles matching the requested brand. Brand matching is case-insensitive. Return 0 when there is no match.
2. `getSecondMin()`: return every mobile at the second distinct minimum price. Return null when there is no second distinct price.

The main method prints the total brand price (or the required no-brand message), followed by the brand and price of every mobile at the second distinct minimum price. If no second distinct price exists, print `Prices are same`.

## 2. Important interpretation — second distinct minimum

The sample prices are:

```text
25000, 19000, 28000, 25000, 40000
```

After sorting distinct prices:

```text
19000, 25000, 28000, 40000
```

The second distinct minimum is 25000. Both Samsung and Realme have that price, so both records must be returned.

This is not simply the second array element after sorting when the minimum occurs more than once. For example:

```text
100, 100, 150, 200, 250
```

The second distinct minimum is 150, not 100.

## 3. Method 1 — getTotalPrice

```csharp
public static int getTotalPrice(
    MobileDetails[] mobiles,
    string brand)
```

Logic:

1. Return 0 if the array or requested brand is null.
2. Start `totalPrice` at 0.
3. Traverse every mobile.
4. Compare brand names using `StringComparison.OrdinalIgnoreCase`.
5. Add the price of every matching mobile.
6. Return the total.

Do not stop after the first match. Several mobiles can share the same brand.

**Time complexity:** O(n).  
**Extra space:** O(1).

## 4. Method 2 — getSecondMin

```csharp
public static MobileDetails[] getSecondMin(
    MobileDetails[] mobiles)
```

The implementation uses a one-pass approach:

1. Maintain `minimumPrice` and `secondMinimumPrice` as nullable integers.
2. For each mobile:
   - If its price is below the current minimum, move the old minimum into the second-minimum variable and update the minimum.
   - Otherwise, if its price is strictly above the minimum and below the current second minimum, update the second minimum.
3. If no second distinct price was found, return null.
4. Traverse the original array again and collect every mobile whose price equals the second minimum.
5. Return those mobile objects in their original input order.

Using nullable values avoids relying on a magic sentinel such as `int.MaxValue`.

**Time complexity:** O(n).  
**Extra space:** O(k), where k is the number of mobiles at the second distinct minimum price.

The method does not sort or mutate the input array.

## 5. Original sample — dry run

| ID | Price | Brand | Flagship |
|---:|---:|---|---|
| 101 | 25000 | Samsung | true |
| 102 | 19000 | Redmi | false |
| 103 | 28000 | Nokia | true |
| 104 | 25000 | Realme | false |
| 105 | 40000 | Samsung | true |

Requested brand = Samsung.

**Total Samsung price:**

```text
25000 + 40000 = 65000
```

**Second distinct minimum:**

- Minimum price = 19000 (Redmi).
- Second distinct minimum = 25000.
- Two mobiles have this price: Samsung and Realme.

Expected output:

```text
65000
Samsung : 25000
Realme : 25000
```

## 6. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Brand appears multiple times | Sum every matching price |
| Brand differs only by letter case | Treat it as a match |
| Brand does not exist | Return 0 and print the no-brand message |
| Several mobiles share the second distinct minimum | Return all of them |
| Minimum price occurs multiple times | Skip duplicate minimums when finding the second distinct price |
| Every mobile has the same price | Return null and print `Prices are same` |
| Only one distinct price exists | Return null |
| Input array is null or empty | Return null from `getSecondMin` |
| Original array is not sorted | Find the correct second distinct minimum without changing input order |

## 7. Problems in the original Java implementation

1. It sorts the input array in place, even though the method only needs to identify the second distinct minimum.
2. If every mobile has the same price, its temporary result array remains empty, but the following loop accesses `arr[0]`. This can cause an index-out-of-range error.
3. It uses repeated array copying to build results. A list is simpler and more efficient.
4. The C# rewrite uses a one-pass calculation of the two smallest distinct prices, then a second pass to collect all records at the second minimum.

## 8. Common mistakes

1. Returning only one mobile when multiple mobiles share the second minimum price.
2. Treating the second occurrence of the minimum as the second distinct minimum.
3. Ignoring duplicate minimum prices.
4. Comparing brands case-sensitively.
5. Sorting the original array unnecessarily.
6. Accessing the first result before checking whether a second distinct price exists.
7. Forgetting to include every matching brand price in `getTotalPrice()`.

## 9. C# concepts used

- Classes, private fields and constructors.
- Getter/setter methods.
- Arrays of objects.
- `List<MobileDetails>` and `ToArray()`.
- Nullable integers (`int?`).
- One-pass minimum and second-minimum tracking.
- Case-insensitive string comparison.
- Boolean parsing.
- Returning arrays or null.
- Line-based input with `Console.ReadLine()`.

## 10. Verification

The regression suite checks the original sample, case-insensitive brand matching, repeated brands, duplicate minimum prices, multiple mobiles at the second minimum, and the no-second-distinct-price condition. IPA36 must remain unverified until its .NET 8 build and regression tests complete successfully.
