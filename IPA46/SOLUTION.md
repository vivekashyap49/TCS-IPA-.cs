# IPA46 — Player Search by Side

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA46/Question.txt)  
**Original Java implementation:** [Answer.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA46/Answer.java)  
**C# implementation:** [Answer.cs](Answer.cs)

## 1. Problem summary

Create a `Player` class with the following attributes:

| Attribute | Type |
|---|---|
| `id` | `int` |
| `country` | `string` |
| `side` | `string` |
| `price` | `double` |

The program reads four Player objects and a search-side string. It must find every player whose side matches the search string without considering letter case, then display the matching IDs in ascending order.

## 2. Important discrepancy: question statement vs Java implementation

The written question says:

- `searchPlayerForMatch` returns an array of **Player objects**.
- The main method sorts the IDs in ascending order and prints them.

The supplied Java implementation instead returns an `int[]` of IDs and sorts that array inside `searchPlayerForMatch`.

This C# solution follows the written method contract: it returns a `Player[]`, and the main method sorts those Player objects by ID before printing the IDs. The sample output remains the same.

The Java implementation returns null when there are no matches. This C# method returns an empty array instead, which is easier to use safely; the main method preserves the required visible output by printing `NA` when no match exists.

## 3. Method — searchPlayerForMatch

### Logic

1. Return an empty array if the source array is null/empty or the requested side is blank.
2. Create a `List<Player>` to collect matches.
3. Traverse the input array once.
4. Skip null Player entries.
5. Compare each player's side with the requested side using `StringComparison.OrdinalIgnoreCase`.
6. Add every exact side match to the list.
7. Convert the list to a Player array and return it.

**Time complexity:** O(n)  
**Extra space:** O(k), where k is the number of matching players.

The comparison is an exact side match, ignoring case. This follows the Java implementation's `equalsIgnoreCase`; it is not a substring search.

## 4. Sorting and output in Main

The returned Player array is sorted by ID in the main method:

```csharp
Array.Sort(
    matchingPlayers,
    (first, second) => first.getId().CompareTo(second.getId()));
```

The main method then prints each matching player's ID.

If there are no matches, it prints:

```text
NA
```

If there are k matches, sorting takes O(k log k). Total time complexity for the program is O(n + k log k).

## 5. Original sample — dry run

| ID | Country | Side | Price |
|---:|---|---|---:|
| 1 | India | Batting | 2,500,000 |
| 2 | Australia | Batting | 1,000,000 |
| 3 | Srilanka | Bowling | 1,700,000 |
| 4 | England | Bowling | 2,000,000 |

Search side: `Batting`.

- Player 1 matches.
- Player 2 matches.
- Players 3 and 4 do not match.
- The matching IDs are already in ascending order: 1, 2.

Expected output:

```text
1
2
```

## 6. Edge cases

| Scenario | Expected behaviour |
|---|---|
| No player matches | Print `NA` |
| Search side uses different letter case | Match successfully |
| Matching IDs are not in input order | Print IDs in ascending order |
| Several players match | Return and print every match |
| All four players match | Print all four IDs in ascending order |
| Blank search side | Return no matches |
| Null/empty array passed to method | Return an empty array |
| Null entries in the array | Skip them |

## 7. Common mistakes

1. Returning only the first matching player.
2. Comparing side names case-sensitively.
3. Sorting country or price instead of player ID.
4. Sorting IDs in the search method when the written question assigns sorting to main.
5. Returning IDs when the written method contract requires Player objects.
6. Returning null and then dereferencing it in main.
7. Using substring matching even though the supplied Java implementation uses exact equality.
8. Printing the IDs in original order without sorting.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter and setter methods.
- Arrays of objects.
- `List<Player>` and `ToArray()`.
- Case-insensitive string comparison.
- `Array.Sort` with a comparison lambda.
- Null and empty-array handling.
- Invariant-culture input parsing.

## 9. Verification

Six dedicated regression scenarios cover the original sample, case-insensitive matching, no-match handling, unsorted IDs, and multiple matching players. The solution is marked verified only after the .NET 8 build and all dedicated IPA46 scenarios pass.
