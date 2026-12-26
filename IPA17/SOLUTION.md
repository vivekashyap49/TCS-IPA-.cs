# IPA17 — Student by Grade and Month

**Original question:** [IPA17/IPA17.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA17/IPA17.txt)  
**Original Java implementation:** [IPA17.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA17/IPA17.java)  
**Main C# solution:** [IPA17.cs](IPA17.cs)  
**Alternative C# solution:** [IPA17_AnotherSolution.cs](IPA17_AnotherSolution.cs)

## 1. Problem summary

Create a `Student` class with private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `rollNo` | `int` | Student roll number |
| `name` | `string` | Student name |
| `subject` | `string` | Subject |
| `grade` | `char` | Grade |
| `date` | `string` | Date in DD/MM/YYYY format |

Read four student records, then a grade character and a month number.

Implement `findStudentByGradeAndMonth()`. It must return every student whose grade and date month match the inputs, sorted by ascending roll number. Return `null` if no student matches.

For each returned student, print the name and subject on separate lines. Print the number of matching students last. If the method returns null, print exactly `No student found`.

## 2. Main solution approach

1. Read each student's five input fields.
2. Parse the date using `DateTime.ParseExact(date, "dd/MM/yyyy", CultureInfo.InvariantCulture)`.
3. Compare the student's grade with the requested grade.
4. Compare the parsed date's `Month` with the requested month.
5. Sort matching records by `RollNo` in ascending order.
6. Return null for an empty result; otherwise return the matching array.
7. Print each student's name and subject, then the array length.

The main solution uses LINQ's `Where()`, `OrderBy()` and `ToArray()`.

## 3. Original sample 1 — dry run

Input students:

| Roll no. | Name | Subject | Grade | Date |
|---:|---|---|:---:|---|
| 111 | Arijit | Math | B | 22/09/2023 |
| 101 | Priyanka | English | A | 30/03/2022 |
| 107 | Shreosi | History | C | 13/05/2022 |
| 105 | Tatan | Physics | A | 27/03/2022 |

Requested grade = A; requested month = 3.

- Arijit: grade B — excluded.
- Priyanka: grade A and month 3 — included.
- Shreosi: grade C — excluded.
- Tatan: grade A and month 3 — included.
- Sort matching roll numbers: 101, 105.

Expected output:

```text
Priyanka
English
Tatan
Physics
2
```

## 4. Original sample 2 — no match

Requested grade = A; requested month = 7. No student satisfies both conditions.

Expected output:

```text
No student found
```

## 5. Why parse the date instead of manually extracting characters?

The Java source manually collects day, month and year characters using index positions. That approach depends on the input always having exactly the expected layout. C#'s `DateTime.ParseExact()` expresses the required format directly and gives the month as an integer.

For example:

```csharp
DateTime date = DateTime.ParseExact(
    student.Date,
    "dd/MM/yyyy",
    CultureInfo.InvariantCulture);

int month = date.Month;
```

This also handles leading-zero months such as `03` correctly.

## 6. Alternative solution

The alternate file uses ordinary loops rather than LINQ:

- First pass counts matching students.
- Second pass copies the matches into an exactly sized array.
- Insertion sort orders the matches by roll number.
- Returns null if the count is zero.

This makes the filtering and sorting steps explicit and is useful for exams where you want to demonstrate loops and arrays without LINQ.

## 7. Complexity analysis

Let `n` be the number of input students and `k` the number of matches.

| Approach | Time | Extra space |
|---|---:|---:|
| Main — LINQ filter + sort | O(n + k log k) | O(k) |
| Alternative — two passes + insertion sort | O(n + k²) | O(k) |

With four students, both are easily sufficient. The LINQ approach is shorter; the loop-based approach is useful for understanding the mechanics.

## 8. Important C# concepts

- **Class and object:** each student is represented by an object.
- **Private data / encapsulation:** data is exposed through public read-only properties.
- **Parameterized constructor:** initializes all five attributes.
- **char:** stores the single grade character.
- **DateTime.ParseExact:** parses the exact DD/MM/YYYY format.
- **LINQ Where:** filters matching records.
- **OrderBy:** sorts by roll number.
- **ToArray:** returns an array as required by the question.
- **null:** signals that no student matched.
- **Insertion sort:** demonstrates manual ascending sorting in the alternate solution.

## 9. Common mistakes

1. Comparing the full date instead of only its month.
2. Comparing the month as a substring without parsing the date.
3. Forgetting that the input date is DD/MM/YYYY.
4. Sorting by name instead of roll number.
5. Sorting descending instead of ascending.
6. Returning an empty array when the question explicitly requires null.
7. Printing the count before the student details.
8. Printing only one matching student.
9. Changing the exact no-match message.
10. Treating the grade as a string when the method expects a char.
