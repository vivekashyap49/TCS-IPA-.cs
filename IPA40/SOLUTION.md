# IPA40 — Cars

**Original question:** [IPA40.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA40/IPA40.txt)  
**Original Java implementation:** [IPA40.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA40/IPA40.java)  
**C# implementation:** [IPA40.cs](IPA40.cs)

## 1. Problem summary

Create a `Car` class with four attributes in this exact constructor order:

| Attribute | Type | Meaning |
|---|---|---|
| `make` | `string` | Manufacturer |
| `model` | `string` | Car model |
| `year` | `int` | Manufacturing year |
| `price` | `double` | Car price |

Implement two static methods:

```csharp
public static Car findMostExpensiveCar(Car[] cars)

public static Car getCarByMakeAndModel(
    Car[] cars,
    string make,
    string model)
```

- `findMostExpensiveCar` returns the car with the highest price, or null when the array is empty.
- `getCarByMakeAndModel` returns the first car matching both make and model, ignoring letter case, or null when no match exists.

The main method reads four cars followed by the make and model to search for.

## 2. Important discrepancy in the original question

The written description says the first method's output order should be:

```text
make
model
year
price
```

However, the original Java implementation and the supplied sample output both print:

```text
make
model
price
year
```

This solution follows the **original Java program and sample output**, so the order is price first and year second. The second method prints year first and price second, exactly as the sample does.

This distinction matters because an otherwise correct solution can fail an exact-output test if it follows the prose rather than the supplied sample.

## 3. Method 1 — findMostExpensiveCar

### Logic

1. If the array is null or empty, return null.
2. Create a reference named `mostExpensiveCar`, initially null.
3. Traverse the array once.
4. Skip null entries.
5. If no car has been selected yet, select the current car.
6. Otherwise, replace the selected car only if the current car's price is strictly greater.
7. Return the selected car.

The method returns the actual `Car` object, not just its price.

### Why not sort?

The original Java solution sorts the entire input array and then returns the last element. Sorting is unnecessary when the only requirement is to find one maximum.

The C# implementation uses one traversal and does not modify the caller's array.

**Time complexity:** O(n)  
**Extra space:** O(1)

If multiple cars share the highest price, this implementation retains the first one in input order. The question does not specify a tie-breaking rule; this gives deterministic behaviour.

## 4. Method 2 — getCarByMakeAndModel

### Logic

1. Return null if the array, make or model argument is null.
2. Traverse the cars in input order.
3. Skip null entries.
4. Compare the make using `StringComparison.OrdinalIgnoreCase`.
5. Compare the model using the same case-insensitive comparison.
6. Return the first car for which both comparisons match.
7. If the loop finishes without a match, return null.

Both conditions must be true. Matching only the make or only the model is not sufficient.

**Time complexity:** O(n)  
**Extra space:** O(1)

If duplicate make/model pairs exist, the first matching car is returned.

## 5. Original sample — dry run

Input:

| Make | Model | Year | Price |
|---|---|---:|---:|
| Mercedes | S-Class | 2020 | 1,250,000 |
| BMW | 5-Series | 2019 | 900,000 |
| Audi | A4 | 2022 | 800,000 |
| Jaguar | F-PACE | 2021 | 1,100,000 |

Search make = `Audi`; search model = `A4`.

### Highest-priced car

- Start with Mercedes at 1,250,000.
- BMW is cheaper, so keep Mercedes.
- Audi is cheaper, so keep Mercedes.
- Jaguar is cheaper, so keep Mercedes.

The method returns the Mercedes object.

### Make/model search

- Mercedes does not match.
- BMW does not match.
- Audi and A4 both match.
- Return the Audi object immediately.

Expected output:

```text
Mercedes
S-Class
1250000.0
2020
2022
800000.0
```

## 6. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Empty or null array | Return null |
| Highest price is at the first position | Return the first car |
| Highest price is at the last position | Return the last car |
| Cars are not sorted by price | Still find the maximum |
| Two cars have the same maximum price | Keep the first maximum |
| Make uses different letter case | Match successfully |
| Model uses different letter case | Match successfully |
| Make matches but model does not | Return null |
| Model matches but make does not | Return null |
| Duplicate make/model pairs | Return the first match |
| No matching make/model | Print the no-car message |
| Decimal prices | Parse and print using invariant culture |

## 7. Common mistakes

1. Sorting the original array just to find the maximum.
2. Returning the maximum price instead of the corresponding `Car` object.
3. Using case-sensitive string equality.
4. Checking make and model with OR instead of AND.
5. Returning the last matching car when the required search can return the first.
6. Printing year and price in the wrong order for the supplied sample.
7. Printing an integer-looking double as `1250000` instead of `1250000.0`.
8. Forgetting to print the no-car message for a null result.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter and setter methods.
- Arrays of objects.
- `foreach` loops.
- Returning object references and null.
- Case-insensitive string comparison with `StringComparison.OrdinalIgnoreCase`.
- One-pass maximum selection.
- `double.Parse` with invariant culture.
- Formatting a double with invariant culture.

## 9. Verification

The regression suite includes the original sample plus dedicated cases for no match, case-insensitive search, maximum at different input positions, equal maximum prices, duplicate make/model pairs, and decimal prices. The solution is marked verified only after the .NET 8 build and all dedicated IPA40 cases pass.
