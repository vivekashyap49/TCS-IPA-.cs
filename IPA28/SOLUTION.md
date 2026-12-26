# IPA28 — Find Team by Country and Runs

**Original question:** [IPA28/IPA28.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA28/IPA28.txt)  
**Original Java implementation:** [IPA28.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA28/IPA28.java)  
**C# implementation:** [IPA28.cs](IPA28.cs)

## 1. Problem summary

Create a `Team` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `tId` | `int` | Team/player identifier |
| `tName` | `string` | Team/player name |
| `tCountry` | `string` | Country |
| `tRun` | `int` | Runs scored |

Read the number of teams, create that many Team objects, then read a minimum-run value and a country. Implement `findPlayer()` to return the first Team object satisfying both conditions:

1. Country matches the requested country, ignoring letter case.
2. Runs scored is strictly greater than the supplied run value.

Print all four attributes of the returned object. If no object qualifies, print the exact required message.

## 2. Method contract

```csharp
public static Team findPlayer(Team[] teams, int minimumRuns, string country)
```

- Search all teams in their original input order.
- Match country names case-insensitively.
- Use strict greater-than: `team.gettRun() > minimumRuns`.
- Return the first qualifying Team object.
- Return null when no team matches.

This is a first-match search, not a maximum-run search. Do not sort the array or select the team with the highest runs unless the question explicitly asks for that.

## 3. Algorithm

1. Check that the array and search country are not null.
2. Traverse the array using `foreach`.
3. Skip null entries.
4. Compare country using `StringComparison.OrdinalIgnoreCase`.
5. Check whether runs are strictly greater than the requested minimum.
6. Return immediately when both conditions are true.
7. Return null if the loop finishes without a match.

## 4. Original sample — dry run

Input teams:

| ID | Name | Country | Runs |
|---:|---|---|---:|
| 1 | Arijit | India | 43 |
| 2 | Doremon | China | 40 |
| 3 | Donal | England | 32 |

Search minimum runs = 35; country = China.

- Arijit: country does not match.
- Doremon: country matches and 40 > 35, so return this object immediately.
- Donal is not checked because the first qualifying result has already been found.

Expected output:

```text
2
Doremon
China
40
```

## 5. Important boundary and search behaviour

| Team country | Team runs | Search country | Minimum | Result |
|---|---:|---|---:|---|
| China | 40 | China | 35 | Match |
| China | 35 | China | 35 | No match |
| china | 36 | China | 35 | Match |
| India | 99 | China | 35 | No match |

Both conditions are required. A high run count cannot compensate for a country mismatch.

If two or more teams qualify, the first one in the input array is returned. This follows the original Java loop, which returns immediately on the first match.

## 6. Complexity analysis

For `n` teams:

| Measure | Complexity |
|---|---:|
| Best-case time | O(1) |
| Worst-case time | O(n) |
| Extra space | O(1) |

The method uses one traversal and does not create another collection.

## 7. C# concepts used

- Classes, private fields and parameterized constructors.
- Getters and setters.
- Arrays of objects.
- `foreach` loops.
- Case-insensitive string comparison.
- Returning an object reference or null.
- Early return when a match is found.
- Reading a variable number of records from console input.

## 8. Common mistakes

1. Using `>=` instead of the required strict `>`.
2. Checking runs but forgetting to check country.
3. Comparing country names case-sensitively.
4. Returning the team with the highest runs instead of the first qualifying team.
5. Returning only the team ID instead of the Team object.
6. Printing only the name rather than all four fields.
7. Printing a different no-match message.
8. Sorting the teams and changing the required first-match behaviour.
