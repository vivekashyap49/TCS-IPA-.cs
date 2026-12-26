# IPA53 — Course Status

**Original question:** [IPA53.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA53/IPA53.txt)  
**Original Java implementation:** [Solution.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA53/Solution.java)  
**C# implementation:** [Solution.cs](Solution.cs)

## 1. Problem summary

Create a `Course` class with the following attributes and constructor order:

| Attribute | Type |
|---|---|
| `CourseName` | `string` |
| `CourseNumber` | `int` |
| `Mode` | `string` |
| `Sharedata` | `bool` |

Implement:

```csharp
public static string findCourseStatus(
    Course[] courses,
    string requestedCourseName)
```

Search for the requested course name without considering letter case. Return the status based on its course number.

## 2. Status rules

| Course number | Returned status |
|---:|---|
| 1000 or above | `High` |
| 500 to 999 | `Medium` |
| Below 500 | `Low` |
| Course not found | `null` |

The main method prints `No course found` when the method returns null.

## 3. Important wording correction

The question says the input string appears in the "side attribute". The Course class has no `Side` attribute. The original Java solution and both supplied samples make clear that the intended field is `CourseName`.

The C# implementation therefore searches `Course.CourseName`, using:

```csharp
string.Equals(
    course.CourseName,
    requestedCourseName,
    StringComparison.OrdinalIgnoreCase)
```

This is an exact name comparison that ignores uppercase/lowercase differences; it is not a partial substring search.

## 4. Logic — step by step

1. Read the four course records from standard input.
2. Create each `Course` object in the required constructor sequence.
3. Read the requested course name.
4. Traverse the course array once.
5. Skip null course entries safely.
6. Compare each course name with the requested name using ordinal case-insensitive comparison.
7. For the first matching course, return `High`, `Medium`, or `Low` according to the thresholds.
8. If no course matches, return null.
9. In `Main`, print the returned status or `No course found`.

The question's `Mode` and `Sharedata` attributes are stored as required but do not affect the status calculation.

## 5. Sample 1 — dry run

Input courses:

| Course name | Number | Mode | Sharedata |
|---|---:|---|---|
| Java | 1200 | Online | False |
| Python | 600 | Offline | False |
| HTML | 800 | Offline | False |
| JavaScript | 300 | Online | True |

Requested course: `Python`

- Java does not match.
- Python matches.
- Its course number is 600.
- 600 is at least 500 and below 1000.

Output:

```text
Medium
```

## 6. Sample 2 — no match

Requested course: `PHP`

No course has that name, so the method returns null.

Output:

```text
No course found
```

## 7. Boundary cases

| Course number | Expected status | Reason |
|---:|---|---|
| 1001 | High | Above 1000 |
| 1000 | High | Inclusive upper threshold |
| 999 | Medium | Below 1000 |
| 500 | Medium | Inclusive lower threshold |
| 499 | Low | Below 500 |
| 0 | Low | Below 500 |

Additional cases: mixed-case course names, no matching course, null or empty arrays, and null entries in the array.

## 8. Java-to-C# differences

| Java | C# |
|---|---|
| `String` | `string` |
| `boolean` | `bool` |
| `equalsIgnoreCase()` | `string.Equals(..., StringComparison.OrdinalIgnoreCase)` |
| Getter/setter methods | Properties with `get` and `set` |
| `Scanner.nextLine()` | `Console.ReadLine()` |
| `Integer.parseInt()` | `int.Parse()` |

The C# properties provide the required getters and setters without writing five pairs of repetitive methods.

## 9. Complexity

- **Time:** O(n), where n is the number of courses. Each course is checked at most once.
- **Extra space:** O(1), excluding the input array created by Main.

## 10. Verification checklist

The regression tests cover both original samples, all status boundaries (499, 500, 999 and 1000), case-insensitive matching, no match, null/empty arrays, null course entries, and property get/set behavior. The solution must pass its dedicated tests and the repository's .NET 8 build before being marked verified.
