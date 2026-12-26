# IPA49 — Bill Status and Connection Search

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA49/Question.txt)  
**Original Java implementation:** [Answer.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA49/Answer.java)  
**C# implementation:** [Answer.cs](Answer.cs)

## 1. Problem summary

Create a `Bill` class with private fields:

| Field | Type |
|---|---|
| `billNo` | `int` |
| `name` | `string` |
| `typeOfConnection` | `string` |
| `billAmount` | `double` |
| `status` | `bool` |

Implement two static methods:

```csharp
public static Bill[] findBillWithMaxBillAmountBasedOnStatus(
    Bill[] bills,
    bool requestedStatus)

public static int getCountWithTypeOfConnection(
    Bill[] bills,
    string requestedConnectionType)
```

The first method returns all bills having the maximum amount among bills with the requested payment status, sorted by bill number. The second counts bills of the requested connection type.

## 2. Critical correction to the Java implementation

The Java code first finds the maximum bill amount across the entire array and only afterwards filters by payment status.

That is incorrect when the highest bill belongs to the other status. The written requirement asks for the maximum amount **among bills whose status matches the requested status**.

This C# implementation applies the status filter during the maximum search. It then collects every matching bill tied at that filtered maximum and sorts those bills by bill number.

## 3. Method — findBillWithMaxBillAmountBasedOnStatus

1. Return null for a null or empty array.
2. Scan the array and consider only non-null bills whose status matches the requested status.
3. Track the maximum amount among those eligible bills.
4. If no bill has the requested status, return null.
5. Scan again and collect every eligible bill whose amount equals the maximum.
6. Sort the result by bill number in ascending order.
7. Return the sorted array.

**Time complexity:** O(n + k log k), where n is the input size and k is the number of bills tied at the maximum.  
**Extra space:** O(k) for the result collection.

All bills tied at the maximum are returned; the method does not stop after the first one.

## 4. Method — getCountWithTypeOfConnection

1. Return 0 for a null/empty array or null search string.
2. Traverse every non-null bill.
3. Compare the connection type with `StringComparison.OrdinalIgnoreCase`.
4. Increment the count for every exact match.
5. Return the count.

**Time complexity:** O(n).  
**Extra space:** O(1).

The comparison is case-insensitive but exact; `Prepaid` matches `PREPAID`, not `Pre`.

## 5. Original sample — dry run

Input records:

| Bill no. | Customer | Connection | Amount | Paid? |
|---:|---|---|---:|---|
| 111 | Aman Mittal | Prepaid | 914.25 | true |
| 222 | Rekha Kumar | Prepaid | 1425.75 | false |
| 333 | Samyra Gupta | Prepaid | 1305.00 | true |
| 444 | Mohit Saxena | Postpaid | 1300.50 | false |

Requested status: `false`  
Requested connection type: `Prepaid`

- Among unpaid bills, 1425.75 is the maximum.
- Bill 222 is therefore returned.
- Three bills have the Prepaid connection type.

Expected output:

```text
222#Rekha Kumar
3
```

## 6. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Maximum amount belongs to a different status | Ignore it when finding the requested status's maximum |
| Multiple bills share the eligible maximum | Return every tied bill |
| Tied bills arrive out of bill-number order | Sort ascending by bill number |
| No bill has the requested status | Return null and print the status message |
| No bill has the requested connection type | Return 0 and print the connection message |
| Connection type differs only by case | Count it as a match |
| Empty/null array | Return null for the maximum search and 0 for the count |
| Null entries | Skip them safely |

## 7. Common mistakes

1. Finding the global maximum before applying the status filter.
2. Returning only one bill when multiple bills tie for the maximum.
3. Forgetting to sort the returned bills by bill number.
4. Comparing connection types case-sensitively.
5. Counting only the first matching connection.
6. Treating no matching status and no matching connection as the same condition.
7. Making the Bill fields public even though the question explicitly requires private attributes.
8. Reading a customer name with token-based input and losing spaces.

## 8. C# concepts used

- Encapsulation with private fields.
- Parameterized constructors and getter/setter methods.
- Arrays of objects.
- Two-pass maximum selection and tie collection.
- `List<Bill>` and LINQ `OrderBy`.
- Case-insensitive string comparison.
- Invariant-culture numeric parsing.

## 9. Verification

Seven dedicated regression scenarios cover the original sample, status-specific maximum selection, tied maximums and sorting, no matching status, no matching connection type, case-insensitive comparisons and an empty bill array. The solution is marked verified only after the .NET 8 build and all dedicated IPA49 scenarios pass.
