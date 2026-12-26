# IPA37 — Songs by Artist

**Original question:** [IPA37.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA37/IPA37.txt)  
**Original Java implementation:** [IPA37.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA37/IPA37.java)  
**C# implementation:** [IPA37.cs](IPA37.cs)

## 1. Problem summary

Create a `Song` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Song ID |
| `title` | `string` | Song title |
| `artist` | `string` | Artist name |
| `duration` | `double` | Song duration |

Read five songs, followed by two artist names. Implement two static methods in `MyClass`:

1. `findSongDurationForArtist()`: return the sum of durations of all songs by the first requested artist. Return 0 if there is no matching song.
2. `getSongsInAscendingOrder()`: return all songs by the second requested artist, sorted by ascending duration. Return null if no song matches.

All artist searches are case-insensitive.

## 2. Method 1 — findSongDurationForArtist

```csharp
public static double findSongDurationForArtist(
    Song[] songs,
    string artist)
```

Logic:

1. Return 0 if the array or artist is null.
2. Initialize `totalDuration` to 0.
3. Visit every song.
4. Compare its artist with the requested artist using `StringComparison.OrdinalIgnoreCase`.
5. Add the duration of every matching song.
6. Return the sum.

Do not return after the first match. An artist may have multiple songs.

**Time complexity:** O(n).  
**Extra space:** O(1).

## 3. Method 2 — getSongsInAscendingOrder

```csharp
public static Song[] getSongsInAscendingOrder(
    Song[] songs,
    string artist)
```

Logic:

1. Return null if the array or artist is null.
2. Collect every song whose artist matches the requested artist, ignoring case.
3. Return null if no songs matched.
4. Sort the matching songs by duration in ascending order.
5. Return the resulting array.

The solution uses LINQ `OrderBy`. It is stable, so equal durations retain their input order. The question states that the combination of artist and duration is unique, so two songs by the same artist should not have identical durations.

**Time complexity:** O(n + k log k), where n is the input size and k is the number of matching songs.  
**Extra space:** O(k).

## 4. Original sample 1 — dry run

| ID | Title | Artist | Duration |
|---:|---|---|---:|
| 2150 | In time | Justin Timberlake | 4 |
| 250 | Cry Me | Justin Timberlake | 3 |
| 1200 | Mirrors | Justin Timberlake | 5 |
| 1300 | That's the way it is | celion dion | 5 |
| 500 | Ashes | celion dion | 3 |

First requested artist = celion dion.

```text
5 + 3 = 8.0
```

Second requested artist = Justin Timberlake.

Matching songs sorted by duration:

1. Cry Me — 3
2. In time — 4
3. Mirrors — 5

Expected output:

```text
8.0
250
Cry Me
2150
In time
1200
Mirrors
```

The duration is printed with at least one decimal place, matching the Java sample's `8.0` rather than printing `8`.

## 5. Original sample 2 — no matches

The first requested artist (Bryan Adams) is absent, so the duration method returns 0 and prints:

```text
There are no songs with given artist
```

The second requested artist (Michael Larkson) is also absent, so the sorting method returns null and prints the same message.

## 6. Important corrections to the previous C# conversion

1. The earlier C# conversion exposed the Song fields as public. This rewrite makes them private and provides getters/setters.
2. It used Java-style Scanner and JavaCompat helpers. Both have been removed.
3. The sorting method now returns null safely when no artist matches.
4. The new sorting method does not mutate the original song array.
5. Artist comparisons are case-insensitive in both methods.
6. Duration totals use double arithmetic and invariant formatting to preserve the sample's decimal output.

## 7. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Artist appears in multiple records | Sum all matching durations |
| Artist differs only by letter case | Match |
| First requested artist does not exist | Print the duration no-match message |
| Second requested artist does not exist | Return null and print the no-match message |
| First artist exists but second does not | Print the sum, then the no-match message |
| First artist does not exist but second does | Print the no-match message, then sorted song details |
| Durations contain decimal fractions | Preserve fractional values in the sum |
| Songs are not in duration order | Sort matching songs ascending |
| No matching songs | Return null from the sorting method |

## 8. Common mistakes

1. Summing only the first song by an artist.
2. Comparing artist names case-sensitively.
3. Sorting all songs instead of only songs by the requested artist.
4. Sorting by ID or title instead of duration.
5. Returning an empty array when the question expects null.
6. Printing the song title before its ID.
7. Printing a whole-number duration without the decimal format shown in the sample.
8. Using integer arithmetic for song durations.

## 9. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter/setter methods.
- Arrays of objects.
- `List<Song>` and `ToArray()`.
- Double-precision arithmetic.
- Case-insensitive string comparison.
- LINQ `OrderBy`.
- Invariant-culture number parsing and formatting.
- Returning arrays or null.

## 10. Verification

The regression suite checks both original samples, case-insensitive artist matching, duration totals, ascending ordering, decimal sums, and independent no-match outcomes. IPA37 must remain unverified until its .NET 8 build and regression tests complete successfully.
