# IPA30 — Documents with Odd Pages

**Original question:** [DocsWithOddPages.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA30/DocsWithOddPages.txt)  
**Original Java implementation:** [DocsWithOddPagesByAssId.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA30/DocsWithOddPagesByAssId.java)  
**C# implementation:** [DocsWithOddPagesByAssId.cs](DocsWithOddPagesByAssId.cs)

## 1. Problem summary

Create a `Document` class with four attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Document identifier |
| `title` | `string` | Document title |
| `folderName` | `string` | Folder containing the document |
| `pages` | `int` | Number of pages |

Read exactly four Document objects. Implement `docsWithOddPages()` to return all documents whose page count is odd, sorted by ID in ascending order.

If no document has an odd page count, return null and print:

```text
All pages are even
```

## 2. Method contract

```csharp
public static Document[] docsWithOddPages(Document[] documents)
```

- Select documents where `pages % 2 != 0`.
- Include every odd-page document.
- Sort selected documents by ID ascending.
- Return the original Document objects in a new array.
- Return null when no document qualifies.
- A null input array also returns null defensively.

## 3. Algorithm

1. Check whether the input array is null.
2. Filter out null entries and documents whose page count is even.
3. Sort the remaining objects by ID ascending.
4. Convert the result to an array.
5. Return null if the result is empty; otherwise return the array.

LINQ makes the filtering and sorting intent clear. It also avoids repeatedly resizing an array inside a loop.

## 4. Original sample — dry run

| ID | Title | Folder | Pages | Odd? |
|---:|---|---|---:|---|
| 1 | resume | personal | 50 | No |
| 2 | question1 | exams | 55 | Yes |
| 3 | question2 | exams | 45 | Yes |
| 4 | India | misc | 40 | No |

Selected documents: IDs 2 and 3. They are already in ascending ID order.

Expected output:

```text
2 question1 exams 55
3 question2 exams 45
```

## 5. Edge cases

- **All even pages:** return null; Main prints the required message.
- **All odd pages:** return all four documents.
- **Only one odd-page document:** return an array containing that one object.
- **Unsorted input IDs:** output is still sorted by ID ascending.
- **Same ID:** LINQ's `OrderBy` is stable, so equal IDs retain input order.
- **Zero pages:** zero is even, so it is excluded.
- **Negative page count:** modulo still determines odd/even mathematically; a negative odd integer is selected. The question does not specify validation for negative page counts.

## 6. Complexity analysis

For `n` documents and `k` odd-page documents:

| Operation | Complexity |
|---|---:|
| Filtering | O(n) |
| Sorting | O(k log k) |
| Total | O(n + k log k) |
| Extra space | O(k) |

Here the input size is fixed at four, but the method itself works for arrays of any length.

## 7. C# concepts used

- Classes, private fields and parameterized constructors.
- Getters and setters.
- Arrays of objects.
- LINQ `Where()`, `OrderBy()` and `ToArray()`.
- Modulo operator `%`.
- Returning an array or null.
- String interpolation.
- Reading mixed numeric and line-based input safely.

## 8. Common mistakes

1. Checking `pages % 2 == 0` instead of odd pages.
2. Returning only the first odd-page document.
3. Forgetting to sort by document ID.
4. Sorting descending instead of ascending.
5. Returning an empty array when the required no-result convention is null.
6. Printing the no-result message even when odd-page documents exist.
7. Sorting the original array unnecessarily.
8. Repeatedly resizing an array using `Array.Resize` inside a loop.
