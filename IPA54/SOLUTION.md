# IPA54 — Count Courses by Mode, Rating and Certificate

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA54/Question.txt)  
**Original Java implementation:** [Solution.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA54/Solution.java)  
**C# implementation:** [Solution.cs](Solution.cs)

## 1. Problem summary

Create a `Course` class with the required attributes and constructor order:

| Attribute | Type |
|---|---|
| `CourseId` | `int` |
| `CourseName` | `string` |
| `CourseRating` | `double` |
| `Mode` | `string` |
| `HaveCertificate` | `bool` |

Implement:

```csharp
public static int CountCourse(
    Course[] courses,
    string requestedMode,
    double minimumRating)
```

Count only courses that satisfy all three conditions:
1. The course offers a certificate.
2. Its rating is greater than or equal to the supplied minimum rating.
3. Its mode matches the requested mode, ignoring letter case.

If the count is zero, `Main` prints `No course found`.

## 2. Logic — step by step

1. Read four course records.
2. Create each Course object using the required constructor sequence.
3. Read the minimum rating and requested mode.
4. Traverse the array once.
5. Skip null course objects.
6. Compare mode using `StringComparison.OrdinalIgnoreCase`.
7. Check the certificate flag and inclusive rating threshold.
8. Increment the count only when all three conditions are true.
9. Print the count if it is positive; otherwise print `No course found`.

The course ID and course name are stored as required but do not participate in the filtering conditions.

## 3. Sample 1 — dry run

| Course | Rating | Mode | Certificate |
|---|---:|---|---|
| Java | 5 | Online | True |
| Python | 3 | Offline | False |
| HTML | 4 | Offline | True |
| JavaScript | 2 | Online | False |

Minimum rating: 3  
Requested mode: Online

- Java qualifies: certificate is available, rating 5 is at least 3, and mode matches.
- JavaScript is excluded because it has no certificate and its rating is below 3.
- Python and HTML are excluded because their mode is Offline.

Output:

```text
1
```

## 4. Sample 2 — no match

Minimum rating: 5  
Requested mode: Offline

- Python has no certificate and rating 3.
- HTML has a certificate but rating 4 is below 5.
- No course satisfies all three conditions.

Output:

```text
No course found
```

## 5. Important boundary and filtering cases

| Case | Expected behavior |
|---|---|
| Rating exactly equals minimum | Include if other conditions match |
| Rating below minimum | Exclude |
| Certificate is false | Exclude |
| Mode differs only in letter case | Include |
| Mode is different | Exclude |
| Several courses qualify | Count every qualifying course |
| No course qualifies | Return 0; Main prints message |
| Null/empty array | Return 0 |
| Null course entry | Skip it |

## 6. Java-to-C# differences

| Java | C# |
|---|---|
| `double` | `double` |
| `boolean` | `bool` |
| `equalsIgnoreCase()` | `string.Equals(..., StringComparison.OrdinalIgnoreCase)` |
| Getter/setter methods | Properties with `get` and `set` |
| `Scanner.nextLine()` | `Console.ReadLine()` |
| `Double.parseDouble()` | `double.Parse()` |

The C# properties provide getters and setters while keeping the class concise.

## 7. Complexity

- **Time:** O(n), where n is the number of courses.
- **Extra space:** O(1), excluding the input array.

The method does not sort or create another collection.

## 8. Verification checklist

Dedicated tests cover both supplied samples, inclusive rating comparison, case-insensitive mode matching, certificate filtering, multiple matches, fractional ratings, null/empty arrays and null entries. The solution must pass the dedicated tests and the repository's .NET 8 build before being marked verified.
