# IPA03 — Student

**Original question:** [IPA3/IPA3.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA3/IPA3.txt)  
**C# implementation:** [IPA3.cs](IPA3.cs)

## 1. What the program must do

The input contains four student records. Each record stores a roll number, name, branch, score and a day-scholar flag.

The program performs two independent operations:

1. Count day scholars whose score is strictly greater than 80.
2. Find the second-highest scoring student among students who are **not** day scholars.

The second result is printed as `rollNo#name#score`. A score is formatted with at least one decimal place to match the sample output (for example, `70.0`).

## 2. Approach A — Count qualifying day scholars

1. Start the count at zero.
2. Visit every student.
3. Increment the count only when both conditions are true:
   - `IsDayScholar == true`
   - `Score > 80`
4. Return the count.

The comparison is strictly greater than 80. A score of exactly 80 does not qualify.

## 3. Approach B — Second-highest non-day-scholar

Do not include day scholars in this calculation.

Use two references:

- `highestScorer`: highest score among eligible students seen so far.
- `secondHighestScorer`: second-highest score among eligible students seen so far.

For each non-day-scholar:

1. If the current student beats the highest score, move the old highest into second place and update the highest.
2. Otherwise, if the student beats the current second place, update second place.
3. Ignore day scholars.

If fewer than two non-day-scholars are present, there is no second-highest eligible student, so return `null`.

The question guarantees that the combination of day-scholar flag and score is unique. Therefore, two non-day-scholars cannot have equal scores.

## 4. Dry run — original sample

| Roll no. | Name | Score | Day scholar? |
|---:|---|---:|---|
| 1001 | Ashwa | 85 | Yes |
| 1002 | Preeti | 70 | No |
| 1003 | Uma | 85 | No |
| 1004 | Akash | 90 | Yes |

**Count day scholars scoring above 80**

- Ashwa: day scholar and (85 > 80) — count.
- Preeti: not a day scholar — skip.
- Uma: not a day scholar — skip.
- Akash: day scholar and (90 > 80) — count.

Count = 2.

**Second-highest non-day-scholar**

Eligible students are Preeti (70) and Uma (85).

- Highest score: 85 — Uma.
- Second-highest score: 70 — Preeti.

Expected output:

```text
2
1002#Preeti#70.0
```

## 5. Complexity analysis

Let (n) be the number of students.

| Method | Time | Extra space |
|---|---:|---:|
| `FindCountOfDayScholarStudents` | (O(n)) | (O(1)) |
| `FindStudentWithSecondHighestScore` | (O(n)) | (O(1)) |

Both methods make one pass through the input array. The second method does not sort or copy the students.

## 6. C# concepts used

- **Class and constructor:** `Student` represents one student.
- **Properties:** `get; set;` provides the required getters and setters with private backing fields.
- **Boolean condition:** `student.IsDayScholar && student.Score > 80` checks both count conditions.
- **continue:** Skips day scholars while finding the second-highest non-day-scholar.
- **Two-reference technique:** Tracks the highest and second-highest eligible students in one pass.
- **Invariant formatting:** Keeps decimal output independent of the machine's regional settings.

## 7. Important correction to the source question

The question's null-condition sentence says to return `null` when no student is a day scholar. That conflicts with its main requirement (find the second-highest student among non-day-scholars) and with the Java implementation's filtering logic.

This solution follows the coherent requirement and sample behaviour: it returns `null` only when fewer than two non-day-scholars exist. In particular, if all four students are non-day-scholars, the method still finds the second-highest score.

## 8. Edge cases to verify

- A day scholar scores exactly 80; it must not be counted.
- A day scholar scores 81; it must be counted.
- No day scholars exist, but at least two non-day-scholars exist; the second-highest non-day-scholar must still be returned.
- Only one non-day-scholar exists; return `null`.
- All four students are day scholars; return `null` for the second method.
- Decimal scores retain at least one decimal place in the output.
