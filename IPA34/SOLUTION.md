# IPA34 — Player Details

**Original question:** [PlayerDetails.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA34/PlayerDetails.txt)  
**Original Java implementation:** [PlayerDetails.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA34/PlayerDetails.java)  
**C# implementation:** [PlayerDetails.cs](PlayerDetails.cs)

## 1. Problem summary

Create a `Player3` class with these private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Player ID |
| `name` | `string` | Player name |
| `country` | `string` | Player's country |
| `matchesPlayed` | `int` | Number of matches played |
| `runsScored` | `int` | Runs scored |

Provide a parameterized constructor and getter/setter methods.

Implement this static method in `Solution`:

```csharp
public static Player3[] findPlayerName(
    Player3[] players,
    string country,
    int minimumRuns)
```

Return every player whose country matches the requested country and whose runs scored are **strictly greater** than the given threshold. Country matching is case-insensitive. Return null when no player qualifies.

In `Main`, read the player count, player details, requested country and run threshold. Print qualifying players in dictionary order by name. Print `No player found` if there are no matches.

## 2. Important interpretation of the question

### A. Use runs scored, not matches played

The `matchesPlayed` attribute must be read and stored, but it is not part of the filtering condition. The condition is based on `runsScored`.

### B. The run comparison is strict

The question says runs scored must be greater than the input value:

```csharp
player.getRunsScored() > minimumRuns
```

A player with exactly the threshold value must not qualify.

### C. Country matching is case-insensitive

These values should match:

- `India`
- `INDIA`
- `india`
- `iNdIa`

Use `StringComparison.OrdinalIgnoreCase` rather than the case-sensitive `==` comparison.

### D. Sort names, not IDs or runs

The output order is alphabetical by player name. The ID is printed alongside the name but is not used as the sorting key.

The C# solution uses `OrderBy` with `StringComparer.OrdinalIgnoreCase` for predictable, case-insensitive dictionary-style ordering. LINQ `OrderBy` is stable, so names that compare equal ignoring case retain their original input order.

### E. Match the supplied output format

The question's note shows a colon with spaces, but both its sample output and Java implementation print the ID and name without spaces around the colon. This solution follows the sample:

```text
3:Arijit
1:Arnab
5:Priyanka
```

## 3. Method — findPlayerName

Logic:

1. Check whether the player array or requested country is null. If so, return null.
2. Create an empty `List<Player3>`.
3. Traverse every player.
4. Skip null entries.
5. Compare the player's country with the requested country, ignoring case.
6. Check whether `runsScored > minimumRuns`.
7. Add the player to the list only when both conditions are true.
8. Return null if the list is empty; otherwise convert it to a `Player3[]`.

**Time complexity:** O(n) for filtering n players.  
**Extra space:** O(k), where k is the number of matching players.

The main method then sorts k matching players by name. Sorting takes O(k log k) time.

## 4. Original sample 1 — dry run

Input:

| ID | Name | Country | Matches | Runs |
|---:|---|---|---:|---:|
| 1 | Arnab | India | 4 | 94 |
| 2 | Virat | UK | 5 | 68 |
| 3 | Arijit | India | 82 | 87 |
| 4 | Raj | India | 21 | 78 |
| 5 | Priyanka | India | 12 | 86 |

Requested country = India. Minimum runs = 80.

| Player | Country matches? | Runs > 80? | Selected? |
|---|---|---|---|
| Arnab | Yes | 94 > 80 | Yes |
| Virat | No | 68 > 80 is false | No |
| Arijit | Yes | 87 > 80 | Yes |
| Raj | Yes | 78 > 80 is false | No |
| Priyanka | Yes | 86 > 80 | Yes |

Selected players in input order: Arnab, Arijit, Priyanka.

After alphabetical sorting: Arijit, Arnab, Priyanka.

Expected output:

```text
3:Arijit
1:Arnab
5:Priyanka
```

## 5. Original sample 2 — no match

Requested country = UK. Minimum runs = 80.

Virat belongs to UK, but has scored only 68 runs. No player satisfies both conditions.

Expected output:

```text
No player found
```

## 6. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Country differs only by letter case | Match the country |
| Runs equal the threshold | Exclude the player |
| Runs one above the threshold | Include the player |
| Country matches but runs are below threshold | Exclude the player |
| Runs exceed threshold but country differs | Exclude the player |
| Several players qualify | Return all qualifying players |
| Names are not in alphabetical order | Sort by name before printing |
| Names differ only by letter case | Keep stable input order for equal case-insensitive names |
| No player qualifies | Return null and print the no-match message |
| Empty player array | Return null |

## 7. Common mistakes

1. Using `>=` instead of the required strict `>`.
2. Filtering by matches played instead of runs scored.
3. Comparing country names case-sensitively.
4. Returning only the first qualifying player instead of all matching players.
5. Sorting by player ID instead of player name.
6. Printing the records in their original input order without sorting.
7. Printing `No player found` when some players qualify.
8. Returning an empty array when the original Java method and question expect null for no matches.
9. Using the wrong output punctuation or adding spaces around the colon.

## 8. C# concepts used

- Classes, objects and parameterized constructors.
- Private fields with getter/setter methods.
- Arrays of objects.
- `List<Player3>` and `ToArray()`.
- `foreach` loops.
- Case-insensitive string comparison.
- LINQ `OrderBy` and stable sorting.
- Returning an array of objects or null.
- Line-based input with `Console.ReadLine()`.

## 9. Verification

The repository regression suite includes both original samples and additional checks for case-insensitive country matching, strict run thresholds, alphabetical ordering, stable ties and no-match cases. The IPA34 entry must remain unverified until the .NET 8 build and regression run complete successfully.
