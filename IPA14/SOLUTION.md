# IPA14 — Movie

**Original question:** [IPA14/IPA14.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA14/IPA14.txt)  
**Original Java implementation:** [IPA14.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA14/IPA14.java)  
**C# implementation:** [IPA14.cs](IPA14.cs)

## 1. Problem summary

Create a `Movie` class with four attributes:

| Attribute | C# type | Meaning |
|---|---|---|
| `MovieName` | `string` | Movie name |
| `Company` | `string` | Production company |
| `Genre` | `string` | Movie genre |
| `Budget` | `int` | Movie budget |

The constructor initializes all four attributes. C# auto-properties provide the required getters and setters.

The `Solution` class reads four movie records and a genre to search for.

## 2. Method — `getMovieByGenre()`

```csharp
public static Movie[] getMovieByGenre(
    Movie[] movies,
    string searchGenre)
```

The method must:

1. Inspect every movie in the input array.
2. Compare its genre with `searchGenre` without considering letter case.
3. Collect every matching `Movie` object.
4. Return the matching objects as a `Movie[]`.
5. Return an empty array if there are no matches.

The original order of matching movies is preserved.

## 3. Important discrepancy in the Java source

The written question explicitly requires `getMovieByGenre()` to return an array of `Movie` objects. The supplied Java implementation instead returns a `String[]` containing the labels `High Budget Movie` and `Low Budget Movie`.

This C# rewrite follows the written method contract and returns `Movie[]`. The main method then prints the budget classification for each returned movie. This keeps filtering and classification as separate responsibilities.

## 4. Budget classification

The question specifies a strict threshold of 80,000,000:

```text
If budget > 80,000,000:
    High Budget Movie
Otherwise:
    Low Budget Movie
```

| Budget | Expected classification |
|---:|---|
| 250,000,000 | High Budget Movie |
| 80,000,001 | High Budget Movie |
| 80,000,000 | Low Budget Movie |
| 79,999,999 | Low Budget Movie |
| 25,000,000 | Low Budget Movie |

**Important:** Exactly 80,000,000 is a low-budget movie because the condition is greater than (`>`), not greater than or equal to (`>=`).

## 5. Step-by-step logic

### Reading the input

1. Create a `Movie[]` of length four.
2. Read the movie name, company, genre and budget for each movie.
3. Create a `Movie` object and store it in the array.
4. Read the requested genre.

### Filtering movies

1. Check whether the movie array or requested genre is null/blank.
2. Create an empty `List<Movie>`.
3. Traverse the array using `foreach`.
4. Compare each non-null movie's genre with the requested genre using `StringComparison.OrdinalIgnoreCase`.
5. Add every matching movie to the list.
6. Convert the list to `Movie[]` and return it.

### Printing the classification

1. Traverse the returned movie array.
2. Check whether each budget is greater than 80,000,000.
3. Print `High Budget Movie` if true; otherwise print `Low Budget Movie`.

If no genre matches, the returned array is empty and the main method prints nothing. No separate no-match message is specified in the question or sample.

## 6. Dry run — original sample

Input:

| Movie | Company | Genre | Budget |
|---|---|---|---:|
| aaa | Marvel | Action | 250,000,000 |
| bbb | Marvel | Comedy | 25,000,000 |
| ccc | Marvel | Comedy | 2,000,000 |
| ddd | Marvel | Action | 300,000,000 |

Search genre: `Action`

The matching objects are `aaa` and `ddd`.

- aaa: 250,000,000 is greater than 80,000,000 → High Budget Movie
- ddd: 300,000,000 is greater than 80,000,000 → High Budget Movie

Expected output:

```text
High Budget Movie
High Budget Movie
```

## 7. Complexity analysis

Let (n) be the number of movies.

| Operation | Time complexity | Extra space |
|---|---:|---:|
| Genre filtering | (O(n)) | (O(k)) |
| Budget classification | (O(k)) | (O(1)) |
| Overall | (O(n)) | (O(k)) |

Here, (k) is the number of matching movies. The list stores only matching references; it does not clone the movie objects.

## 8. C# concepts used

- **Class and object:** Each movie is represented by a `Movie` object.
- **Auto-properties:** `get; set;` provides getters and setters.
- **Parameterized constructor:** Initializes the movie attributes.
- **Array of objects:** Stores the four input movies.
- **List:** Collects a variable number of matching objects.
- **ToArray():** Converts the list to the required `Movie[]` return type.
- **foreach:** Traverses the movie collection.
- **StringComparison.OrdinalIgnoreCase:** Performs case-insensitive genre comparison.
- **Conditional operator:** Chooses the high- or low-budget label.
- **Array.Empty<Movie>():** Returns an empty typed array when no result is available.

## 9. Edge cases covered

1. Genre search with different letter casing.
2. Budget exactly equal to 80,000,000.
3. Budget just above the threshold.
4. Budget just below the threshold.
5. No movie matches the requested genre.
6. Multiple matching movies are all returned.
7. Matching movies retain their original input order.
8. Non-matching movies are excluded from classification.

## 10. Common mistakes to avoid

1. Returning a `string[]` from `getMovieByGenre()` when the question asks for `Movie[]`.
2. Returning only the first matching movie instead of all matches.
3. Using case-sensitive genre comparison.
4. Printing a classification for a movie whose genre does not match.
5. Using `>= 80000000` instead of the required strict `> 80000000`.
6. Sorting the results even though the question does not ask for sorting.
7. Printing an invented no-match message when the sample contract specifies no such message.
