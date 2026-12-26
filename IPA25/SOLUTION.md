# IPA25 — Cinema: Director Average and Rating/Budget Search

**Original question:** [IPA25/IPA25.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA25/IPA25.txt)  
**Original Java implementation:** [IPA25.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA25/IPA25.java)  
**C# implementation:** [IPA25.cs](IPA25.cs)

## 1. Problem summary

Create a `Cinema` class with four attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `movieId` | `int` | Movie identifier |
| `director` | `string` | Director name |
| `rating` | `int` | Movie rating |
| `budget` | `int` | Movie budget in crores (INR) |

Read four Cinema objects, followed by a director name, a rating and a budget.

Implement two methods:

1. `findAvgBudgetByDirector()`: return the average budget of all movies directed by the specified director, or 0 if there are no matches.
2. `getMovieByRatingBudget()`: return the matching Cinema object only if rating and budget both match and rating is a factor of budget; otherwise return null.

## 2. Method 1 — average budget by director

```csharp
public static int findAvgBudgetByDirector(Cinema[] cinemas, string director)
```

- Compare director names without case sensitivity.
- Include every movie by that director.
- Sum all matching budgets and divide by the number of matching movies.
- Return 0 if no movie matches.

The method returns an integer, matching the source method signature. Integer division therefore discards any fractional part of the average. A `long` accumulator is used for the sum to reduce overflow risk during accumulation.

## 3. Method 2 — find movie by rating and budget

```csharp
public static Cinema getMovieByRatingBudget(
    Cinema[] cinemas, int rating, int budget)
```

All three conditions must hold:

1. The movie rating equals the requested rating.
2. The movie budget equals the requested budget.
3. The requested rating divides the budget exactly: `budget % rating == 0`.

Return the actual Cinema object, not just its ID. Main prints the object's ID. Return null if no movie qualifies.

A zero rating is rejected before modulo is evaluated, preventing division-by-zero.

## 4. Original sample — dry run

| Movie ID | Director | Rating | Budget |
|---:|---|---:|---:|
| 1101 | GVM | 4 | 100 |
| 1201 | Shankar | 5 | 500 |
| 1301 | Shankar | 3 | 50 |
| 1401 | GVM | 5 | 300 |

Requested director = GVM; rating = 5; budget = 300.

**Average budget for GVM:**

```text
(100 + 300) / 2 = 200
```

**Movie search:**

- Movie 1401 has rating 5 and budget 300.
- 300 % 5 = 0, so rating is a factor of budget.
- Return that Cinema object; Main prints its ID.

Expected output:

```text
200
1401
```

## 5. Important source-code correction

The written question requires `getMovieByRatingBudget()` to return a Cinema object or null. The original Java implementation returns an integer movie ID and uses 0 as a not-found sentinel.

This C# rewrite follows the written contract. It returns the matching Cinema object, and Main prints the object's ID.

The original Java implementation also evaluates `budget % rating` without guarding against rating 0. This version returns null for a zero requested rating instead of throwing a divide-by-zero exception.

## 6. Important edge cases

- **Case-insensitive director:** `GVM`, `gvm` and `Gvm` match.
- **Multiple movies by one director:** all matching budgets contribute to the average.
- **No director match:** return 0 and print the specified director message.
- **All three movie conditions required:** matching rating and budget alone is insufficient if the factor condition fails.
- **Rating equals budget:** factor condition is satisfied for non-zero rating.
- **Rating 0:** return null safely.
- **No movie match:** return null and print the specified movie-search message.
- **Duplicate rating/budget pairs:** the question guarantees there are none.
- **Fractional average:** the method's integer return type means the fractional part is discarded.

## 7. Complexity analysis

For `n` movies:

| Method | Time | Extra space |
|---|---:|---:|
| `findAvgBudgetByDirector()` | O(n) | O(1) |
| `getMovieByRatingBudget()` | O(n) | O(1) |

Each method performs at most one traversal and does not sort or copy the array.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Getters and setters.
- Arrays of objects and `foreach`.
- Case-insensitive comparison with `StringComparison.OrdinalIgnoreCase`.
- Returning an object reference or null.
- Accumulation using `long`.
- Modulo operator `%`.
- Guarding against division by zero.

## 9. Common mistakes

1. Returning a movie ID instead of a Cinema object from the search method.
2. Checking only rating and budget but forgetting the factor condition.
3. Using `rating % budget` instead of `budget % rating`.
4. Comparing director names case-sensitively.
5. Calculating the average using only the first matching movie.
6. Dividing by zero when no director matches.
7. Evaluating modulo with rating zero.
8. Returning a dummy object instead of null when there is no match.
9. Printing a different message from the exact message in the question.
