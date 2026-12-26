# IPA07 — SIM Circle Transfer

**Original question:** [IPA7/IPA7.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA7/IPA7.txt)  
**C# implementation:** [IPA7.cs](IPA7.cs)

## 1. What the program must do

Create a `Sim` class with these five attributes:

- `simId` — SIM identifier (`int`)
- `customerName` — customer's name (`string`)
- `balance` — account balance (`double`)
- `ratePerSecond` — call rate per second (`double`)
- `circle` — current telecom circle (`string`)

Read five SIM records, followed by the source circle (`circle1`) and destination circle (`circle2`).

Implement `transferCustomerCircle(Sim[] sims, string circle1, string circle2)`:

1. Find every SIM whose current circle matches `circle1`, ignoring letter case.
2. Change each matching SIM's circle to `circle2`.
3. Return only the transferred SIM objects.
4. Sort the returned objects by `ratePerSecond` in **descending** order (highest rate first).
5. Return `null` if no SIM matches.

The question says rates are unique. This implementation also handles equal rates deterministically by retaining their original input order.

## 2. Important naming difference in the supplied sources

The question text asks for a method named `transferCustomerCircle` in class `Solution`. The accompanying Java source instead uses class `IPA7` and method `transfer`.

To respect both references, the C# code exposes the requested method as `Solution.transferCustomerCircle`, keeps `IPA7.Main` as the runnable entry point, and provides an `IPA7.transfer` compatibility wrapper for the Java method name.

## 3. Understand the filtering condition

A SIM qualifies only when its current circle matches the requested source circle:

```csharp
string.Equals(
    sim.Circle,
    circle1,
    StringComparison.OrdinalIgnoreCase)
```

This means `AHD`, `ahd` and `Ahd` are treated as the same circle.

After finding a match, update the object itself:

```csharp
sim.Circle = circle2;
```

The returned array contains those same updated SIM objects, not copies.

## 4. Sorting in descending order

The question asks for the highest `ratePerSecond` first. For example:

| SIM ID | Rate per second |
|---:|---:|
| 4 | 2.2 |
| 5 | 1.8 |
| 2 | 1.6 |

The result must therefore be `4, 5, 2`, not `2, 5, 4`.

The implementation uses:

```csharp
transferredSims
    .OrderByDescending(sim => sim.RatePerSecond)
    .ToArray();
```

Do not use `OrderBy` here: it sorts in ascending order.

## 5. Step-by-step algorithm

1. If the input array is null or the source circle is blank, return `null`.
2. Create an empty `List<Sim>`.
3. Visit every SIM in the input array.
4. Skip a null array element defensively.
5. Compare the SIM's circle with `circle1`, ignoring case.
6. If it matches, update its circle to `circle2` and add that SIM to the list.
7. If the list is empty, return `null`.
8. Sort the matching SIMs by rate per second in descending order and return an array.

## 6. Dry run — original sample

Source circle: `AHD`  
Destination circle: `KOL`

| SIM ID | Customer | Original circle | Rate | Transferred? |
|---:|---|---|---:|---|
| 1 | raj | KOL | 1.5 | No |
| 2 | chetan | AHD | 1.6 | Yes |
| 3 | asha | MUM | 1.7 | No |
| 4 | kiran | AHD | 2.2 | Yes |
| 5 | vijay | AHD | 1.8 | Yes |

After updating the three matching SIMs to `KOL`, sort their rates from highest to lowest:

1. SIM 4 — rate 2.2
2. SIM 5 — rate 1.8
3. SIM 2 — rate 1.6

Expected output:

```text
4 kiran KOL 2.2
5 vijay KOL 1.8
2 chetan KOL 1.6
```

## 7. Complexity analysis

Let (n) be the total number of SIMs and (k) be the number that match the source circle.

| Measure | Complexity | Reason |
|---|---:|---|
| Filtering and updating | (O(n)) | Every SIM is inspected once. |
| Sorting | (O(k log k)) | Only transferred SIMs are sorted. |
| Total time | (O(n + k log k)) | Filtering plus sorting. |
| Extra space | (O(k)) | The matching SIM references are stored in a list and returned as an array. |

## 8. C# concepts used

- **Class and constructor:** `Sim` models one SIM record.
- **Private fields:** All five attributes use private backing fields.
- **Properties:** Public `get` and `set` accessors provide idiomatic C# getters and setters.
- **Array of objects:** `Sim[]` stores the five SIM records.
- **List:** `List<Sim>` grows as matching SIMs are found.
- **foreach:** Traverses the input without manual index handling.
- **OrdinalIgnoreCase:** Performs case-insensitive circle matching.
- **LINQ OrderByDescending:** Sorts the selected SIMs from highest rate to lowest.
- **ToArray:** Converts the sorted sequence into the required `Sim[]`.
- **null:** Represents the no-match result.
- **InvariantCulture:** Parses and prints decimal values consistently regardless of system locale.

## 9. Common mistakes to avoid

1. **Sorting ascending:** The question explicitly requires descending rate order.
2. **Returning all SIMs:** Only SIMs from the requested source circle should be returned.
3. **Forgetting to update the circle:** Every returned SIM must show the destination circle.
4. **Case-sensitive matching:** Circle names must be compared without case sensitivity.
5. **Returning an empty array instead of null:** The supplied Java implementation returns `null` when nothing matches.
6. **Sorting before filtering:** Filter first, then sort only the transferred SIMs.
7. **Printing the old circle:** Update the matching SIM object before displaying the result.

## 10. Additional edge cases

- Source circle appears in mixed letter case: matching still works.
- No SIM belongs to the source circle: return `null`; the main method prints nothing, matching the supplied Java program.
- Only one SIM matches: return a one-element array.
- Several SIMs match: return all of them in descending rate order.
- A nonmatching SIM has the highest rate: it must not appear in the result.
- Two matching SIMs have equal rates: retain their input order.
- Source and destination circles are identical: matching SIMs are still returned, with their circle value unchanged.
