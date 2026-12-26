# IPA09 — Book Management

**Original question:** [IPA9/IPA9.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA9/IPA9.txt)  
**C# implementation:** [IPA9.cs](IPA9.cs)

## 1. Problem summary

Create a `Book` class with five private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Book identifier |
| `pages` | `int` | Number of pages |
| `title` | `string` | Book title |
| `author` | `string` | Author name |
| `price` | `double` | Book price |

Provide a parameterized constructor and public getters/setters. In C#, properties with `get` and `set` provide this functionality.

The program reads four books and one title to search. It performs two operations:

1. Find every book having the maximum price.
2. Find the first book whose title exactly matches the requested title.

## 2. Important clarification in the source question

There are three inconsistencies between the written statement and the supplied Java implementation/sample:

- The statement says string comparisons must be case-sensitive, but the Java method uses `equalsIgnoreCase()`. This C# solution uses `StringComparison.Ordinal`, so the comparison is case-sensitive.
- The statement asks for a no-match message for the title search, but the Java `main` method has no `else` branch for that case. The C# solution prints the required message.
- The statement describes the maximum-price method as returning a single `Book`, but the sample output contains **two books tied at the maximum price**. The Java method also returns a `Book[]`. This solution returns all books tied at the maximum price so that the supplied sample is reproduced.

For the title-search output, the supplied Java implementation and sample print the book's ID and page count on separate lines. The C# solution retains that sample format.

## 3. Method 1 — find all books with maximum price

Method signature:

```csharp
public static Book[] findBookWithMaximumPrice(Book[] books)
```

### Logic

1. Check whether the array is null or empty. If so, return `null`.
2. Initialize `maximumPrice` to `double.NegativeInfinity`.
3. Traverse the array and find the maximum price.
4. Traverse the array again.
5. Add every book whose price equals the maximum to a result list.
6. Return the result as an array, or null if no book was found.

### Why use two loops?

The first loop determines the maximum price. The second loop collects **all** books at that price. This preserves ties without sorting the array.

### Dry run

| ID | Title | Price | Maximum? |
|---:|---|---:|---|
| 1 | Bengali | 525.50 | Yes |
| 2 | English | 412.30 | No |
| 3 | History | 525.50 | Yes |
| 4 | geography | 524.00 | No |

Maximum price = 525.50.

The returned array contains:

- Book 1 — Bengali
- Book 3 — History

The program prints:

```text
1 Bengali
3 History
```

## 4. Method 2 — search book by exact title

Method signature:

```csharp
public static Book searchBookByTitle(Book[] books, string title)
```

### Logic

1. Check whether the array or requested title is null.
2. Traverse the array using `foreach`.
3. Compare the stored title and requested title using `StringComparison.Ordinal`.
4. Return the first matching Book object.
5. If no title matches, return `null`.

### Case-sensitive comparison

```csharp
string.Equals(book.Title, title, StringComparison.Ordinal)
```

For example:

| Stored title | Search input | Match? |
|---|---|---|
| English | English | Yes |
| English | english | No |
| English | ENGLISH | No |
| Data Structures | Data Structures | Yes |

Do not replace this with `OrdinalIgnoreCase` or `ToLower()`; the question explicitly requires case-sensitive comparison.

### Dry run

Requested title: `English`

The method checks:

1. Bengali — no match.
2. English — exact match.
3. It immediately returns the second Book object.

The main method prints:

```text
2
456
```

If the title is absent, the method returns null and the main method prints:

```text
No Book found with mentioned attribute.
```

## 5. Step-by-step algorithm

### Maximum-price books

1. Set the maximum price to negative infinity.
2. Scan all non-null books and update the maximum.
3. Create an empty result list.
4. Scan the books again.
5. Add every book whose price equals the maximum.
6. Return the list as an array.

### Search by title

1. Receive the book array and requested title.
2. Visit each book.
3. Compare titles using an ordinal, case-sensitive comparison.
4. Return the first matching book.
5. Return null if no match exists.

## 6. Complexity analysis

Let (n) be the number of books.

| Method | Time | Extra space |
|---|---:|---:|
| Maximum-price books | (O(n)) | (O(k)) |
| Search by title | (O(n)) | (O(1)) |

Here, (k) is the number of books tied at the maximum price. The maximum-price method uses two linear scans and does not sort the books.

## 7. C# concepts used

- **Class:** `Book` models a book.
- **Private fields:** Keep the five attributes encapsulated.
- **Constructor:** Initializes every field when a Book object is created.
- **Properties:** `get` and `set` provide controlled access to private fields.
- **Array of objects:** `Book[]` stores the four books.
- **foreach:** Iterates through the array.
- **List<Book>:** Collects multiple books tied at the maximum price.
- **ToArray():** Converts the result list into the required `Book[]`.
- **StringComparison.Ordinal:** Performs exact, case-sensitive string comparison.
- **null:** Represents a missing result.
- **double.NegativeInfinity:** Allows the maximum-price search to work even if every supplied price is negative.

## 8. Common mistakes to avoid

1. Returning only one book when multiple books share the maximum price.
2. Comparing titles without respecting the case-sensitive requirement.
3. Using `OrdinalIgnoreCase` or `ToLower()` for title comparison.
4. Forgetting to print the no-match message for the title search.
5. Printing the book's ID and title in the title-search section instead of the sample's ID and page count.
6. Sorting the array unnecessarily.
7. Initializing the maximum price to zero, which fails if all input prices are negative.
8. Confusing the returned Book object with the array of maximum-price Book objects.

## 9. Edge cases covered

- Multiple books tied at the maximum price: all are returned in input order.
- Only one book has the maximum price: only that book is returned.
- Search title matches exactly: the corresponding Book object is returned.
- Search title differs only in letter case: it is not treated as a match.
- Search title does not exist: null is returned and the required message is printed.
- Null or empty book array passed to either method: null is returned.
- Empty or null search title: null is returned.
