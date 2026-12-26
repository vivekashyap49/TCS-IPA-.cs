# IPA32 — Travel Agencies

**Original question:** [MyClass.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA32/MyClass.txt)  
**Original Java implementation:** [MyClass.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA32/MyClass.java)  
**C# implementation:** [MyClass.cs](MyClass.cs)

## 1. Problem summary

Create a `TravelAgencies` class with five private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `regNo` | `int` | Agency registration number |
| `agencyName` | `string` | Agency name |
| `packageType` | `string` | Travel package type |
| `price` | `int` | Package price |
| `flightFacility` | `bool` | Whether flight facility is available |

Read four agency records, then a registration number and package type for searching.

Implement two methods:

1. `findAgencyWithHighestPackagePrice()`: return the highest package price in the array.
2. `agencyDetailsForGivenIdAndType()`: return the agency whose registration number and package type match the search, provided that its flight facility is available. Return null if no agency qualifies.

The package-type search is case-insensitive. Print the highest price first. If a matching agency is returned, print its name, a colon, and its price.

## 2. Important source-code bug: three records versus four

The sample input in the question contains **four** agency records:

- A2Z Agency
- SSS Agency
- Cox and Kings
- Global Tours

However, the original Java `main()` creates an array of length 3 and reads only three records. This causes the fourth agency's registration number to be consumed as the search registration number, shifting the remaining input and producing an incorrect result.

This C# rewrite reads four records, following the actual supplied sample. The original Java source has not been treated as authoritative where it contradicts the question's sample.

## 3. Method 1 — findAgencyWithHighestPackagePrice

```csharp
public static int findAgencyWithHighestPackagePrice(
    TravelAgencies[] agencies)
```

- Traverse the agency array once.
- Track the greatest package price.
- Return the greatest price.
- Return 0 for a null or empty array.

The implementation starts from `int.MinValue` and tracks whether any non-null agency was found. This also handles an array whose prices are all negative, rather than incorrectly returning zero.

## 4. Method 2 — agencyDetailsForGivenIdAndType

```csharp
public static TravelAgencies agencyDetailsForGivenIdAndType(
    TravelAgencies[] agencies, int registrationNumber, string packageType)
```

A record qualifies only when all three conditions are true:

1. `flightFacility == true`.
2. Its registration number equals the requested registration number.
3. Its package type matches the requested package type, ignoring letter case.

Use `StringComparison.OrdinalIgnoreCase` for the package comparison. Return the original matching object, not a newly constructed object. If no record satisfies all conditions, return null.

## 5. Original sample — dry run

| Registration | Agency | Package | Price | Flight |
|---:|---|---|---:|---|
| 123 | A2Z Agency | Platinum | 50,000 | true |
| 345 | SSS Agency | Gold | 30,000 | false |
| 987 | Cox and Kings | Diamond | 40,000 | true |
| 888 | Global Tours | Silver | 20,000 | false |

Search registration number = 987; package type = Diamond.

**Highest package price:**

```text
max(50000, 30000, 40000, 20000) = 50000
```

**Agency search:**

- Registration 987 matches Cox and Kings.
- Package type Diamond matches.
- Flight facility is true.
- Return that agency.

Expected output:

```text
50000
Cox and Kings:40000
```

## 6. Important source-code corrections

### A. Read all four input records

The original Java code reads three records even though the sample provides four. This is corrected to four records in Main.

### B. Compare package types by value, not reference

The Java source uses:

```java
ta[i].getPackageType() == pt
```

Java's `==` compares String object references, not string contents. The question requires case-insensitive matching. C# uses:

```csharp
string.Equals(
    agency.getPackageType(),
    packageType,
    StringComparison.OrdinalIgnoreCase)
```

### C. Check all three search conditions

Flight facility, registration number and package type must all match. A matching registration number and package type are not enough if flight facility is false.

### D. Private attributes

The question explicitly requires private attributes. The original converted C# file exposed the fields publicly. This rewrite makes all five fields private and retains getters and setters.

### E. No invented no-match output

The question does not specify a message when the second search returns null. Main therefore prints only the highest package price in that case; it does not invent an additional message.

## 7. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Package type differs only by letter case | Match |
| Registration number differs | No match |
| Flight facility is false | No match |
| Package type matches but flight facility is false | No match |
| No agency satisfies all conditions | Return null |
| Null or empty array for highest-price method | Return 0 |
| Equal highest prices | Return that shared maximum price |
| Null entries in the array | Skip them safely |

## 8. Complexity analysis

For `n` agencies:

| Method | Time | Extra space |
|---|---:|---:|
| `findAgencyWithHighestPackagePrice()` | O(n) | O(1) |
| `agencyDetailsForGivenIdAndType()` | O(n) | O(1) |

Both methods perform a single traversal and do not sort or copy the input array.

## 9. C# concepts used

- Classes, private fields, constructors, getters and setters.
- Arrays of objects.
- `foreach` loops.
- Boolean conditions and short-circuit evaluation.
- Case-insensitive string comparison.
- Returning an object reference or null.
- `int.MinValue` for maximum tracking.
- Invariant-culture numeric parsing.

## 10. Common mistakes

1. Reading only three agencies instead of the four records in the sample.
2. Using `==` for Java String content comparison.
3. Forgetting case-insensitive package-type matching.
4. Ignoring the flight-facility condition.
5. Checking registration number but not package type.
6. Returning an agency even when flight facility is false.
7. Returning the agency name or ID instead of the TravelAgencies object.
8. Printing an invented message when no agency matches.
9. Leaving class attributes public despite the question requiring private attributes.
