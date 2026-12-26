# IPA12 — Medicine Prices

**Original question:** [IPA12/IPA12.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA12/IPA12.txt)  
**Original Java implementation:** [IPA12.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA12/IPA12.java)  
**C# implementation:** [IPA12.cs](IPA12.cs)

## 1. Problem summary

Create a `Medicine` class with four attributes:

| Attribute | C# type | Meaning |
|---|---|---|
| `MedicineName` | `string` | Name of the medicine |
| `Batch` | `string` | Medicine batch identifier |
| `Disease` | `string` | Disease treated by the medicine |
| `Price` | `int` | Medicine price |

Read four Medicine objects and a disease name. Implement:

```csharp
public static int[] getPriceByDisease(
    Medicine[] medicines,
    string disease)
```

The method must:

1. Find every medicine whose disease matches the requested disease.
2. Compare disease names without considering letter case.
3. Collect the prices of all matching medicines.
4. Return those prices in ascending order.
5. Return `null` if there is no match.

The main method prints each returned price on a separate line. If the method returns null, it prints exactly:

```text
No medicine found
```

## 2. Important implementation decisions

- The question specifies a class named `Solution`; the C# rewrite uses that name.
- C# `int[]` is the appropriate counterpart for the Java integer-price array in this problem.
- The model uses C# auto-properties (`get` and `set`) for the four Medicine attributes.
- Disease matching uses `StringComparison.OrdinalIgnoreCase`, so `fever`, `FEVER` and `Fever` match.
- Every matching medicine contributes one price. Duplicate prices are retained because the question asks for prices of all matching medicines, not distinct prices.
- The list is sorted once after collection. This avoids repeatedly resizing and sorting an array while iterating.

## 3. Method logic

### Step-by-step approach

1. If the medicine array is null or the requested disease is empty, return null.
2. Create an empty `List<int>` named `matchingPrices`.
3. Traverse the Medicine array using `foreach`.
4. Skip null entries safely.
5. Compare each medicine's `Disease` with the requested disease using `StringComparison.OrdinalIgnoreCase`.
6. If they match, add that medicine's `Price` to the list.
7. If the list is empty after traversal, return null.
8. Sort the collected prices in ascending order with `List<int>.Sort()`.
9. Convert the list to an array using `ToArray()` and return it.

## 4. Dry run — original sample

Input records:

| Medicine | Batch | Disease | Price |
|---|---|---|---:|
| dolo650 | FAC124W | fever | 100 |
| paracetamol | PAC545B | bodypain | 150 |
| almox | ALM747S | fever | 200 |
| aspirin | ASP849Q | flu | 250 |

Requested disease: `fever`

| Medicine | Disease comparison | Action |
|---|---|---|
| dolo650 | fever = fever | Add 100 |
| paracetamol | bodypain ≠ fever | Skip |
| almox | fever = fever | Add 200 |
| aspirin | flu ≠ fever | Skip |

Collected prices:

```text
[100, 200]
```

After ascending sort:

```text
100
200
```

This matches the original sample output.

## 5. Case-insensitive matching and sorting

Consider the following records:

| Medicine | Disease | Price |
|---|---|---:|
| A | Fever | 300 |
| B | flu | 100 |
| C | FEVER | 100 |
| D | fever | 200 |

Requested disease: `fEvEr`

All three fever records match, even though their letter cases differ. The collected values are `[300, 100, 200]`; after sorting, the method returns:

```text
[100, 200, 300]
```

Duplicate prices remain in the returned array. Sorting does not remove duplicates.

## 6. No-match behaviour

If none of the four medicines has the requested disease, the method returns null. The main method then prints:

```text
No medicine found
```

Do not return an empty array if following the question's required null/no-match behaviour.

## 7. Complexity analysis

Let n be the total number of medicines and k be the number of medicines matching the requested disease.

| Operation | Complexity |
|---|---:|
| Traverse and filter medicines | O(n) |
| Sort the matching prices | O(k log k) |
| Convert the list to an array | O(k) |
| Extra space for matching prices | O(k) |

**Overall time complexity:** O(n + k log k)  
**Extra space complexity:** O(k)

Since the question reads four medicines, n = 4 for the supplied input format. The implementation also works with larger arrays when the method is called directly.

## 8. C# concepts used

- **Class and object:** Each Medicine record is represented by a Medicine object.
- **Auto-properties:** `get` and `set` expose the four attributes.
- **Parameterized constructor:** Initializes the medicine details.
- **Array of objects:** `Medicine[]` stores the four medicine records.
- **List<int>:** Collects a variable number of matching prices.
- **foreach:** Iterates through the medicines.
- **StringComparison.OrdinalIgnoreCase:** Performs case-insensitive disease matching.
- **Sort():** Sorts integer prices in ascending order.
- **ToArray():** Converts the list into the required integer array.
- **null:** Represents the absence of any matching medicine.

## 9. Edge cases to remember

1. No medicine matches the requested disease — return null.
2. Disease is provided in a different letter case — still match.
3. Only one medicine matches — return an array containing one price.
4. Several medicines match — include every matching price.
5. Matching prices arrive in descending or random order — return them sorted ascending.
6. Two matching medicines have the same price — retain both values.
7. A null medicine array or blank requested disease is passed directly — return null.
8. A null entry occurs inside the array — skip it safely.

## 10. Common mistakes to avoid

1. Using case-sensitive comparison such as `==` for disease matching.
2. Returning only the first matching medicine's price.
3. Sorting the entire Medicine array instead of the collected prices.
4. Forgetting to sort in ascending order.
5. Removing duplicate prices with `Distinct()`.
6. Returning an empty array when the required no-match result is null.
7. Printing the medicine name or batch when the output requires only prices.
8. Printing an additional success message that changes the expected output.
