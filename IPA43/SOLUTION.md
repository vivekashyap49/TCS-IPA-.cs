# IPA43 — Student GPA and Course Search

**Original question:** [IPA43.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA43/IPA43.txt)  
**Original Java implementation:** [IPA43.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA43/IPA43.java)  
**C# implementation:** [IPA43.cs](IPA43.cs)

## 1. Problem summary

Create a `Student` class with these attributes in constructor order:

| Attribute | Type |
|---|---|
| `name` | `string` |
| `rollNo` | `string` |
| `age` | `int` |
| `gender` | `char` |
| `course` | `string` |
| `semester` | `int` |
| `GPA` | `double` |

The main method reads four Student objects and a course name. It calculates the average GPA of all students and returns every student enrolled in the requested course.

## 2. Method — calculateAverageGPA

1. Return 0 if the array is null or empty.
2. Initialize the GPA total and student count.
3. Traverse the array and skip null entries.
4. Add each valid student's GPA and increment the count.
5. Return 0 if no valid student was found; otherwise return total divided by count.

**Time complexity:** O(n)  
**Extra space:** O(1)

The average includes all students, not only those enrolled in the requested course.

The main method rounds the average to one decimal place using midpoint-away-from-zero rounding, matching Java's `printf("%.1f", value)` behaviour for ordinary positive GPA values.

## 3. Method — getStudentsByCourse

1. Return an empty array if the source array is null/empty or the requested course is null.
2. Create a `List<Student>`.
3. Traverse students in original input order, skipping null entries.
4. Compare course names using `StringComparison.OrdinalIgnoreCase`.
5. Add every matching student.
6. Convert the list to an array once and return it.

**Time complexity:** O(n)  
**Extra space:** O(k), where k is the number of matching students.

All matches are returned in input order.

## 4. Discrepancy in the original Java implementation

The written question requires an **empty array** when no student matches the requested course. The Java method instead returns `null`, and its main method checks `ans2 != null`.

This C# solution follows the written requirement: it returns `Array.Empty<Student>()` and the main method checks `Length > 0`.

The Java code also repeatedly calls `Arrays.copyOf` every time it finds a match. That repeatedly copies the existing elements and can take O(n²) time. The C# solution uses `List<Student>` and converts to an array once, keeping the filtering operation O(n).

## 5. Original sample — dry run

| Student | Course | GPA |
|---|---|---:|
| John | CSE | 3.5 |
| Alice | EEE | 3.7 |
| Bob | CSE | 3.9 |
| Sarah | ME | 3.2 |

Average GPA:

[
(3.5 + 3.7 + 3.9 + 3.2) / 4 = 3.575
]

Formatted to one decimal place: `3.6`.

For course `CSE`, John and Bob match. Their original input order is preserved.

Expected output:

```text
3.6
John
1234
3.5
Bob
9101
3.9
```

## 6. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Null or empty student array | Average 0; course search returns empty array |
| Null student entries | Skip them |
| No course match | Return empty array |
| Course name uses different letter case | Match successfully |
| Several students match | Return all matches |
| Matching students are separated in input | Preserve input order |
| Decimal GPA values | Preserve decimal output |
| Average GPA | Print one decimal place |

## 7. Common mistakes

1. Averaging only students in the selected course.
2. Dividing by array length when null entries are skipped.
3. Returning only the first course match.
4. Comparing course names case-sensitively.
5. Sorting matching students and changing their input order.
6. Returning null instead of an empty array as the statement requires.
7. Resizing an array on every match.
8. Printing GPA with inconsistent decimal formatting.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Arrays of objects and `foreach`.
- Arithmetic mean.
- `List<Student>` and `ToArray()`.
- Case-insensitive string comparison.
- Null and empty-array handling.
- Invariant-culture parsing and formatting.

## 9. Verification

Five dedicated regression scenarios cover the original sample, case-insensitive course matching, no-match handling, multiple matching students with input-order preservation, and decimal GPA formatting. The solution is marked verified only after the .NET 8 build and every dedicated IPA43 scenario pass.
