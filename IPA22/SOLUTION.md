# IPA22 — Associates for a Given Technology

**Original question:** [IPA22/IPA22.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA22/IPA22.txt)  
**Original Java implementation:** [IPA22.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA22/IPA22.java)  
**C# implementation:** [IPA22.cs](IPA22.cs)

## 1. Problem summary

Create an `Associate` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Associate ID |
| `name` | `string` | Associate name |
| `technology` | `string` | Technology the associate works with |
| `experienceInYears` | `int` | Years of experience |

Read five Associate objects and a search technology. Implement `associatesForGivenTechnology()` to return all associates whose technology matches the requested technology without case sensitivity and whose experience is a multiple of five.

The main method prints the IDs of the returned associates, in their original input order.

## 2. Method contract

```csharp
public static Associate[] associatesForGivenTechnology(
    Associate[] associates, string searchTechnology)
```

- Return every matching Associate object, not just IDs.
- Technology comparison is case-insensitive.
- Experience must satisfy `experienceInYears % 5 == 0`.
- Return null if there are no matches, consistent with the supplied Java implementation.
- Preserve input order; the question does not ask for sorting.

## 3. One-pass algorithm

1. Create an empty `List<Associate>`.
2. Traverse the input array once.
3. Skip null entries.
4. Compare the associate's technology with the requested technology using `StringComparison.OrdinalIgnoreCase`.
5. Check whether experience modulo 5 equals zero.
6. Add the associate only when both conditions are true.
7. Return null if the list is empty; otherwise convert it to an array.

Using a List avoids repeatedly resizing an array with `Arrays.copyOf`, as the original Java code does.

## 4. Original sample — dry run

| ID | Name | Technology | Experience |
|---:|---|---|---:|
| 101 | Alex | Java | 15 |
| 102 | Albert | Unix | 20 |
| 103 | Alferd | Testing | 13 |
| 104 | Alfa | Java | 15 |
| 105 | Almas | Java | 29 |

Search technology = `Java`.

- ID 101: Java matches and 15 % 5 = 0; include.
- ID 102: experience is a multiple of 5, but technology does not match; exclude.
- ID 103: technology does not match and 13 is not a multiple of 5; exclude.
- ID 104: Java matches and 15 % 5 = 0; include.
- ID 105: Java matches, but 29 % 5 = 4; exclude.

Expected output:

```text
101
104
```

## 5. No-match behaviour

If no associate satisfies both conditions, the method returns null. The supplied Java main prints nothing when the result is null; this C# version preserves that behaviour.

Do not print an invented message such as `No associate found`, because the source question does not specify one.

## 6. Important edge cases

- **Case-insensitive technology:** `java`, `JAVA` and `Java` match.
- **Both conditions are required:** matching technology alone is insufficient.
- **Experience 0:** mathematically, zero is a multiple of five because 0 % 5 = 0.
- **Negative multiples:** negative experience values divisible by five also satisfy the modulo condition, although such values are not realistic employment data.
- **Order:** matching objects remain in input order.
- **No matches:** return null.
- **Null array or search string:** return null safely.
- **Null array entries:** skip them.

## 7. Complexity analysis

For `n` associates and `k` matches:

| Measure | Complexity |
|---|---:|
| Time | O(n) |
| Extra space | O(k) |

Each associate is checked once. The result list stores only the matching object references.

## 8. C# concepts used

- Classes, private fields, constructors, getters and setters.
- Arrays of objects and `foreach`.
- `List<T>` and `Add()`.
- `ToArray()` to return an array.
- `StringComparison.OrdinalIgnoreCase`.
- Modulo operator `%`.
- Returning null when there are no results.

## 9. Common mistakes

1. Checking only the technology and forgetting the experience condition.
2. Using `experience % 5 == 5`; the remainder must be zero.
3. Comparing technology case-sensitively.
4. Returning associate IDs instead of Associate objects.
5. Sorting results even though input order should be retained.
6. Including an associate whose experience is 13 or 29.
7. Returning an empty array instead of null when there are no matches.
8. Repeatedly resizing arrays instead of using a List.
9. Printing a no-match message not required by the original program.
