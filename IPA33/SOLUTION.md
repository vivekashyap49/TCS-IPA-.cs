# IPA33 — Newspaper

**Original question:** [NewspaperIPA.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA33/NewspaperIPA.txt)  
**Original Java implementation:** [NewspaperIPA.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA33/NewspaperIPA.java)  
**C# implementation:** [NewspaperIPA.cs](NewspaperIPA.cs)

## 1. Problem summary

Create a `Newspaper` class with four attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `regNo` | `int` | Newspaper registration number |
| `name` | `string` | Newspaper name |
| `publicationYear` | `int` | Year of publication |
| `price` | `int` | Newspaper price |

Read four newspaper records, followed by a publication year and a newspaper name to search.

Implement two static methods in `Solution`:

1. `findTotalPriceByPublicationYear()`: add the prices of every newspaper whose publication year equals the requested year. Return 0 if there is no matching record.
2. `searchNewspaperByName()`: return the matching `Newspaper` object, or null when no name matches.

The main method prints the total price or the required no-year-match message. It then prints the returned newspaper's registration number, name, publication year and price, or the required no-name-match message.

## 2. Important corrections to the supplied code

### A. Do not hard-code the search loop limit

The Java source uses:

```java
for (int i = 0; i < 4; i++)
```

That happens to work for the four-record sample, but it makes the method unnecessarily dependent on one array size. The C# method uses `foreach`, so it examines every element in the supplied array.

### B. Use the exact output labels from the question's sample

The Java main method prints `Publication Year` and `Price` without the required label format. The sample output specifies:

```text
publicationYear-1988
price-15
```

The C# main method follows the sample exactly:

- `regNo-`
- `name-`
- `publicationYear-`
- `price-`

The no-match output also follows the sample's exact text, including the absence of a final full stop in `No Newspaper found with the given name`.

### C. Remove Java compatibility code

The earlier C# conversion used a custom Java-style `Scanner` and `JavaCompat` helper. Neither is needed. This rewrite reads complete input lines with `Console.ReadLine()` and parses integer lines with invariant culture. Newspaper names remain whole lines, so names containing spaces are handled correctly.

### D. Keep the data encapsulated

The earlier C# conversion exposed the four attributes as public fields. This version uses private fields and public getter/setter methods.

### E. Preserve case-insensitive name matching

The question does not explicitly state whether the name search is case-sensitive. The supplied Java implementation uses `equalsIgnoreCase()`. This C# solution preserves that behaviour with `StringComparison.OrdinalIgnoreCase`.

## 3. Method 1 — findTotalPriceByPublicationYear

```csharp
public static int findTotalPriceByPublicationYear(
    Newspaper[] newspapers,
    int publicationYear)
```

Logic:

1. Return 0 if the array is null or empty.
2. Start `totalPrice` at 0.
3. Visit every newspaper in the array.
4. If its publication year equals the requested year, add its price.
5. Return the accumulated total.

Do not return immediately after the first match: multiple newspapers can share a publication year.

**Time complexity:** O(n), where n is the number of newspapers.  
**Extra space:** O(1).

## 4. Method 2 — searchNewspaperByName

```csharp
public static Newspaper searchNewspaperByName(
    Newspaper[] newspapers,
    string name)
```

Logic:

1. Return null if the array or requested name is null.
2. Visit every newspaper in the array.
3. Compare names using `StringComparison.OrdinalIgnoreCase`.
4. Return the original matching object.
5. If the loop finishes without a match, return null.

The method returns the object, not just its registration number or name.

**Time complexity:** O(n) comparisons.  
**Extra space:** O(1).

## 5. Original sample 1 — dry run

Input records:

| Registration | Newspaper | Publication year | Price |
|---:|---|---:|---:|
| 134 | Evening Mail | 2018 | 79 |
| 178 | Morning Mail | 2017 | 65 |
| 176 | Daily News | 2017 | 98 |
| 219 | Times of India | 1988 | 15 |

Search year = 2017. Search name = Times of India.

**Total price for 2017:**

```text
65 + 98 = 163
```

**Name search:** Times of India is found in the fourth record.

Expected output:

```text
163
regNo-219
name-Times of India
publicationYear-1988
price-15
```

Notice that the year used for the first method (2017) is independent of the publication year of the newspaper returned by the second method (1988).

## 6. Original sample 2 — no matches

The requested publication year is 2017, but none of the four newspapers has that year. The requested name is Times of America, which is also absent.

Expected output:

```text
No Newspaper found with the mentioned attribute
No Newspaper found with the given name
```

## 7. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Several newspapers share the requested year | Sum every matching price |
| No newspaper has the requested year | Return 0 and print the year no-match message |
| Newspaper name differs only by letter case | Match |
| Requested name does not exist | Return null and print the name no-match message |
| Year matches but name does not | Print total, then name no-match message |
| Name matches but year does not | Print year no-match message, then newspaper details |
| Null or empty array passed to total method | Return 0 |
| Null array or null name passed to search method | Return null |
| Array contains a null entry | Skip it safely |

## 8. Common mistakes

1. Returning the price of only the first newspaper for a year instead of summing all matches.
2. Searching only the first four positions instead of traversing the supplied array.
3. Comparing names case-sensitively despite the Java source's case-insensitive comparison.
4. Returning a string or registration number instead of a `Newspaper` object.
5. Printing the publication year used in the first search instead of the returned newspaper's own publication year.
6. Dropping spaces from newspaper names while reading input.
7. Changing the required output labels or no-match messages.
8. Leaving the model attributes public instead of private.

## 9. C# concepts used

- Classes, objects and constructors.
- Private fields with getters and setters.
- Arrays of objects.
- `foreach` loops.
- Integer accumulation.
- `string.Equals()` with `StringComparison.OrdinalIgnoreCase`.
- Returning an object reference or null.
- `Console.ReadLine()` and invariant-culture integer parsing.

## 10. Verification

The regression suite includes both original sample inputs and additional scenarios for case-insensitive search, multiple records from one publication year, and independent year/name no-match outcomes. The repository-wide .NET 8 build and test result must pass before this IPA is marked verified.
