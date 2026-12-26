# IPA01 — Course Program

**Original question:** [IPA1/courseProgram.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA1/courseProgram.txt)  
**C# implementation:** [courseProgram.cs](courseProgram.cs)

## 1. What the program must do

The input contains four courses. Each course has:

- Course ID
- Course name
- Course administrator
- Quiz score
- Hands-on score

After reading the four courses, the program reads an administrator name and a hands-on limit. It then performs two independent operations:

1. Calculate the integer average of quiz scores for courses managed by that administrator.
2. Select courses whose hands-on score is strictly less than the limit and print their names in ascending hands-on order.

The output messages follow the original question.

## 2. Approach

### Operation A — Average quiz score by administrator

1. Start `totalQuiz` and `matchingCourseCount` at zero.
2. Visit every course once.
3. Compare the course administrator with the requested administrator using `StringComparison.OrdinalIgnoreCase`.
4. For each match, add its quiz score and increment the count.
5. If the count is zero, return `0`; otherwise return `totalQuiz / matchingCourseCount`.

The division is integer division because the required return type is `int`.

### Operation B — Filter and sort by hands-on score

1. Create a list to store matching courses.
2. Add a course only when `course.HandsOn < handsOnLimit`. Equality does not qualify.
3. If the list is empty, return `null`.
4. Apply stable bubble sort in ascending order of hands-on score.
5. Convert the list to an array and return it.

The sort swaps adjacent elements only when the left value is greater. Therefore, courses with equal hands-on scores keep their original input order.

## 3. Dry run — original sample 1

Requested administrator: `Nisha`  
Hands-on limit: `17`

| Course | Admin | Quiz | Hands-on |
|---|---|---:|---:|
| kubernetes | Nisha | 40 | 10 |
| cassandra | Roshini | 30 | 15 |
| Apache Spark | Nisha | 30 | 12 |
| site core | Tirth | 50 | 20 |

**Average calculation**

- Matching courses: kubernetes and Apache Spark
- Total quiz score: (40 + 30 = 70)
- Count: (2)
- Integer average: (70 / 2 = 35)

**Filtering and sorting**

- kubernetes: (10 < 17) — include
- cassandra: (15 < 17) — include
- Apache Spark: (12 < 17) — include
- site core: (20 < 17) — exclude

Ascending hands-on order: 10, 12, 15.

Expected output:

```text
35
kubernetes
Apache Spark
cassandra
```

## 4. Complexity analysis

Let (n) be the number of input courses and (k) be the number of courses that pass the hands-on filter.

| Part | Time | Extra space |
|---|---:|---:|
| Read input | (O(n)) | (O(n)) for the course array |
| Average by admin | (O(n)) | (O(1)) |
| Filter courses | (O(n)) | (O(k)) |
| Bubble sort | (O(k^2)) | (O(1)) auxiliary |
| **Overall** | **(O(n + k^2))** | **(O(n + k))** including stored courses |

Since (k) cannot exceed (n), the worst-case running time is (O(n^2)).

## 5. Important C# concepts used

- **Class and constructor:** `Course` models one course; its constructor initializes all five attributes.
- **Properties:** `get; set;` gives controlled public access backed by private compiler-generated fields.
- **Array:** Stores the four input course objects.
- **List<T>:** Collects only the courses that satisfy the hands-on condition.
- **foreach:** Visits each course without managing an index.
- **StringComparison.OrdinalIgnoreCase:** Compares administrator names without case sensitivity.
- **ToArray():** Converts the filtered list into the array required by the method.

## 6. Edge cases to verify

- Administrator name differs only by letter case.
- No course matches the administrator.
- No course has a hands-on score below the limit.
- A course has a hands-on score exactly equal to the limit; it must be excluded.
- Two or more qualifying courses have the same hands-on score; their input order must be retained.
- Course names contain spaces, for example `Apache Spark`.

## 7. Contract limitation in the original question

The question uses `0` to mean “no matching administrator”. If a matching course exists and its calculated average is also zero, the return value cannot distinguish those two cases. This implementation follows the stated IPA method signature and output rule rather than silently changing the question's contract.
