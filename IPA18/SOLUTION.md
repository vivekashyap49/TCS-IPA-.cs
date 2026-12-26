# IPA18 — Antenna

**Original question:** [IPA18/IPA18.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA18/IPA18.txt)  
**Original Java implementation:** [IPA18.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA18/IPA18.java)  
**C# implementation:** [IPA18.cs](IPA18.cs)

## 1. Problem summary

Create an `Antenna` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `antennaId` | `int` | Unique antenna ID |
| `antennaName` | `string` | Antenna name |
| `projectLead` | `string` | Person leading the project |
| `antennaVSWR` | `double` | Voltage Standing Wave Ratio |

Provide a parameterized constructor, getters and setters. Read four antenna records, then a name and a VSWR threshold.

## 2. Method 1 — `searchAntennaByName()`

```csharp
public static int searchAntennaByName(Antenna[] antennas, string name)
```

- Traverse the array in input order.
- Compare antenna names without considering letter case.
- Return the ID of the first matching antenna.
- Return 0 when no antenna matches.

The main method prints the returned ID unless it is 0, in which case it prints the no-match message.

## 3. Method 2 — `sortAntennaByVSWR()`

```csharp
public static Antenna[] sortAntennaByVSWR(
    Antenna[] antennas, double maximumVswr)
```

1. Select only non-null antennas whose VSWR is strictly less than the supplied threshold.
2. Sort the selected objects by VSWR in ascending order.
3. Return the sorted array.
4. Return null if no antenna qualifies.

The main method prints the project lead of each returned antenna. If the result is null, it prints `No Antenna found`.

## 4. Important bug in the original Java solution

The original bubble-sort loop uses `a[i]` and `a[i + 1]` inside the inner loop instead of comparing the adjacent elements `a[j]` and `a[j + 1]`. It can therefore fail to sort the filtered antennas correctly.

The C# rewrite uses LINQ's `OrderBy()`, which sorts the complete filtered sequence in ascending order. LINQ ordering is stable, so antennas with equal VSWR retain their original input order.

## 5. Original sample 1 — dry run

| ID | Antenna | Project lead | VSWR |
|---:|---|---|---:|
| 111 | Reconfigurable | Hema | 0.4 |
| 222 | Wearable | Kavya | 0.9 |
| 333 | Microstrip | Teju | 0.3 |
| 444 | Dielectric | Sai | 0.65 |

Requested name = Microstrip; threshold = 0.5.

**Search:** Microstrip matches the third record, so the ID is 333.

**Filter:** VSWR below 0.5 includes Reconfigurable (0.4) and Microstrip (0.3).

**Sort:** Microstrip (0.3), then Reconfigurable (0.4).

Expected output:

```text
333
Teju
Hema
```

## 6. Original sample 2 — no match

Requested name = Resonator; threshold = 0.25.

- No antenna name matches Resonator.
- No antenna has VSWR strictly below 0.25.

Expected output as shown by the original Java sample:

```text
There is no antenna with given parameter
No Antenna found
```

**Wording discrepancy:** The written question says `There is no antenna with the given parameter` (with “the”), while the Java program and its sample output omit “the”. This rewrite preserves the Java sample's exact output to remain consistent with the source examples.

## 7. Additional edge cases

- **Strict threshold:** VSWR exactly equal to the threshold must not be included.
- **All qualify:** Every antenna is returned in ascending VSWR order.
- **Equal VSWR:** Preserve input order among equal values.
- **No qualifying antenna:** Return null, not an empty array.
- **Case-insensitive search:** `microstrip`, `MICROSTRIP` and `Microstrip` match.
- **Duplicate names:** Return the first matching antenna's ID.
- **ID zero:** The problem uses 0 as the not-found sentinel; therefore a real antenna ID of 0 cannot be distinguished from no match.

## 8. Complexity analysis

Let `n` be the number of antennas and `k` the number whose VSWR is below the threshold.

| Method | Time | Extra space |
|---|---:|---:|
| `searchAntennaByName()` | O(n) | O(1) |
| `sortAntennaByVSWR()` | O(n + k log k) | O(k) |

Filtering scans the array once. Sorting the qualifying records takes O(k log k).

## 9. C# concepts used

- Classes, private data and public properties.
- Parameterized constructors.
- Arrays of objects and `foreach`.
- `StringComparison.OrdinalIgnoreCase` for case-insensitive comparison.
- LINQ `Where()` for filtering.
- LINQ `OrderBy()` for ascending sorting.
- `ToArray()` to return an array.
- Nullable result convention using `null`.
- `double.Parse()` with `CultureInfo.InvariantCulture` for decimal input.

## 10. Common mistakes

1. Sorting all antennas before filtering rather than sorting the filtered set.
2. Using `<=` instead of the required strict `<` threshold.
3. Printing antenna names instead of project leads.
4. Returning an empty array instead of null when nothing qualifies.
5. Comparing names case-sensitively.
6. Comparing the wrong indices in bubble sort.
7. Returning the last matching ID instead of the first.
8. Using culture-dependent parsing for decimal VSWR values.
9. Changing the sample's exact no-match output message.
