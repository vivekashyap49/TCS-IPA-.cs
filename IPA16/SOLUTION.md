# IPA16 — Naval Vessel

**Original question:** [IPA16/IPA16.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA16/IPA16.txt)  
**Original Java implementation:** [IPA16.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA16/IPA16.java)  
**C# implementation:** [IPA16.cs](IPA16.cs)

## 1. Problem summary

Create a `NavalVessel` class with six properties: `VesselId`, `VesselName`, `NoOfVoyagesPlanned`, `NoOfVoyagesCompleted`, `Purpose`, and calculated `Classification`. The constructor accepts the first five values in that order. The program reads four vessels, a percentage threshold, and a purpose.

## 2. Method 1 — `findAvgVoyagesByPct()`

```csharp
public static int findAvgVoyagesByPct(NavalVessel[] vessels, int percentage)
```

For each vessel, calculate `completed * 100 / planned`. Include its completed-voyage count in the average when this percentage is greater than or equal to the supplied threshold. Return the integer average, or 0 if no vessel qualifies.

The expression uses integer division, matching the question's Java calculation. A zero planned-voyage count is safely treated as 0% to avoid division by zero.

## 3. Method 2 — `findVesselByGrade()`

```csharp
public static NavalVessel findVesselByGrade(
    NavalVessel[] vessels, string purpose)
```

Find the first vessel whose purpose matches the requested purpose, ignoring letter case. Calculate its completion percentage, assign its classification to the same object, and return it. Return `null` if there is no match.

| Completion percentage | Classification |
|---:|---|
| Exactly 100 | Star |
| 80–99 | Leader |
| 55–79 | Inspirer |
| Any other value | Striver |

## 4. Important discrepancy in the Java source

The written question requires one `NavalVessel` object or `null`. The supplied Java implementation returns an array of every matching vessel. This rewrite follows the written method contract and returns the first matching object, assigning the classification before returning it.

## 5. Dry run — original sample

| Vessel | Planned | Completed | Completion |
|---|---:|---:|---:|
| Rojer | 100 | 100 | 100% |
| Kalam | 200 | 100 | 50% |
| Yashwin | 400 | 300 | 75% |
| Thanishwini | 500 | 500 | 100% |

Threshold = 75; requested purpose = `Army`.

- Qualifying vessels for the average: Rojer, Yashwin and Thanishwini.
- Average = (100 + 300 + 500) / 3 = **300**.
- Yashwin matches Army and has 75% completion, so the classification is **Inspirer**.

Expected output:

```text
300
Yashwin%Inspirer
```

## 6. Boundary conditions

- Exactly 100% is Star.
- 99% and 80% are Leader.
- 79% and 55% are Inspirer.
- 54% and below are Striver.
- Purpose matching is case-insensitive.
- All qualifying vessels contribute to the average.
- No qualifying vessel means average 0.
- No matching purpose means null and the exact required message.
- Zero planned voyages must not cause division by zero.

## 7. Complexity

For `n` vessels:

| Method | Time | Extra space |
|---|---:|---:|
| `findAvgVoyagesByPct()` | O(n) | O(1) |
| `findVesselByGrade()` | O(n) | O(1) |

Both methods use one traversal.

## 8. C# concepts used

- Classes, objects, auto-properties and parameterized constructors.
- Arrays of objects and `foreach`.
- `StringComparison.OrdinalIgnoreCase` for case-insensitive matching.
- Accumulators and integer division.
- Returning an object and using `null` for no match.

## 9. Common mistakes

1. Averaging planned rather than completed voyages.
2. Including vessels below the percentage threshold.
3. Accidentally using floating-point arithmetic instead of the stated integer calculation.
4. Returning an array despite the written single-object method contract.
5. Calculating a grade without assigning it to the returned object.
6. Getting the inclusive grade boundaries wrong.
7. Comparing purpose case-sensitively.
8. Dividing by zero when planned voyages is zero.
9. Changing the exact no-match output message.
