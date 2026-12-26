# IPA31 — Music Playlist Average and Duration Sort

**Original question:** [Music_IPA.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA31/Music_IPA.txt)  
**Original Java implementation:** [Music_IPA.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA31/Music_IPA.java)  
**C# implementation:** [Music_IPA.cs](Music_IPA.cs)

## 1. Problem summary

Create a `Music` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `playListNo` | `int` | Playlist number |
| `type` | `string` | Playlist type/name |
| `count` | `int` | Count associated with the playlist |
| `duration` | `double` | Duration in minutes |

Read four Music objects, then read a count threshold and a duration threshold. Perform two independent operations:

1. Calculate the integer average of counts strictly greater than the count threshold.
2. Return Music objects whose duration is strictly greater than the duration threshold, sorted by duration ascending; print each returned object's type.

## 2. Method 1 — findAvgOfCount

```csharp
public static int findAvgOfCount(Music[] music, int minimumCount)
```

For every non-null Music object:

- Include its count only when `count > minimumCount`.
- Add qualifying counts.
- Divide the total by the number of qualifying playlists.
- Return the integer average.
- Return 0 if no playlist qualifies.

The average is deliberately an integer. C# integer division truncates the fractional part, matching the Java source's integer average.

A `long` accumulator is used for the sum to reduce the risk of integer overflow when adding several count values.

## 3. Method 2 — sortTypeByDuration

```csharp
public static Music[] sortTypeByDuration(
    Music[] music, double minimumDuration)
```

- Include an object only when `duration > minimumDuration`.
- Sort the matching Music objects by duration in ascending order.
- Return the Music objects, not just their type strings.
- Return null when no object qualifies.

The threshold is a `double`, because duration is a double-valued attribute and the source Java main method reads it as a double.

LINQ's `OrderBy()` is stable. If two playlists have equal durations, they retain their original relative input order.

## 4. Original sample 1 — dry run

Input records:

| Playlist | Count | Duration |
|---|---:|---:|
| WorkOut | 10 | 15.2 |
| Dance Party | 20 | 55.5 |
| Childhood Jams | 6 | 50.6 |
| Chill | 30 | 78.89 |

Count threshold = 15.

Only Dance Party (20) and Chill (30) qualify:

```text
Average = (20 + 30) / 2
        = 50 / 2
        = 25
```

Duration threshold = 20.

Qualifying playlists sorted by duration:

| Order | Playlist | Duration |
|---:|---|---:|
| 1 | Childhood Jams | 50.6 |
| 2 | Dance Party | 55.5 |
| 3 | Chill | 78.89 |

Expected output:

```text
25
Childhood Jams
Dance Party
Chill
```

## 5. Original sample 2 — no matches

Count threshold = 50. All four playlist counts are below 50, so the first method returns 0.

Duration threshold = 5000. No playlist duration exceeds 5000, so the second method returns null.

The question's sample output is:

```text
No playlist found.
No playlist found with mentioned attribute.
```

## 6. Important defects corrected from the Java implementation

### A. Duplicate playlist types when durations tie

The Java implementation first sorts a separate duration array, then scans the complete Music array for every sorted duration. If two playlists share the same duration, the scan can append both matching types repeatedly.

This rewrite sorts the matching Music objects directly. Each qualifying playlist appears exactly once.

### B. Return type does not match the question

The question specifies that `sortTypeByDuration` returns a Music object array. The Java implementation instead returns a String array containing types.

The C# method follows the stated contract and returns `Music[]`. Main prints each object's type.

### C. Method names differ

The question specifies `findAvgOfCount` and `sortTypeByDuration`; the Java code uses `findAvg` and `SortDur`. This rewrite uses the names stated in the question.

### D. No-result message punctuation differs

The Java source code omits periods in its no-result messages, while the question's second sample includes periods. This solution follows the displayed question sample, including the periods.

## 7. Boundary conditions

| Condition | Expected behaviour |
|---|---|
| Count equals threshold | Excluded |
| Count greater than threshold | Included in average |
| Duration equals threshold | Excluded |
| Duration greater than threshold | Included in sorted result |
| No count matches | Print `No playlist found.` |
| No duration matches | Print `No playlist found with mentioned attribute.` |
| Equal qualifying durations | Preserve original input order |
| Null input array | Return 0 / null, respectively |

The specification uses 0 as the no-match sentinel for the average. Therefore, a qualifying set whose integer average is exactly zero is indistinguishable from no match; this is inherent in the required method contract.

## 8. Complexity analysis

For `n` playlists and `k` playlists whose durations qualify:

| Method | Time | Extra space |
|---|---:|---:|
| `findAvgOfCount` | O(n) | O(1) |
| `sortTypeByDuration` | O(n + k log k) | O(k) |

## 9. C# concepts used

- Classes, private fields, constructors, getters and setters.
- Arrays of objects and `foreach`.
- `long` accumulator for safer summation.
- Integer division and type conversion.
- LINQ `Where()`, `OrderBy()` and `ToArray()`.
- Stable sorting.
- Returning object arrays or null.
- Parsing doubles with invariant culture.

## 10. Common mistakes

1. Using `>=` instead of strict `>` for either threshold.
2. Calculating the average of all playlists instead of only qualifying playlists.
3. Using floating-point average when the question asks for an integer.
4. Sorting durations descending instead of ascending.
5. Returning strings instead of Music objects.
6. Printing playlist numbers instead of playlist types.
7. Duplicating records when durations are equal.
8. Returning an empty array instead of null when no duration qualifies.
9. Changing the required no-result messages.
