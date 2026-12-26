# IPA04 — College

**Original question:** [IPA4/IPA4.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA4/IPA4.txt)  
**C# implementation:** [IPA4.cs](IPA4.cs)

## 1. What the program must do

Read a number of college records. Each record contains an ID, name, contact number, address and pincode. Then perform two independent searches:

1. Find the college with the maximum pincode.
2. Find the first college whose address matches the requested address, ignoring letter case.

Print the details of each returned college in the sample's exact format. If either method returns `null`, print `No college found with mentioned attribute` for that operation.

## 2. Approach A — College with maximum pincode

1. If the array is empty, return `null`.
2. Initialize the maximum college to the first array element.
3. Visit the remaining colleges.
4. Replace the current maximum only when a strictly greater pincode is found.
5. Return the maximum college.

Starting with the first object (rather than a maximum value of zero) also works if the input contains non-positive pincodes. Using a strict greater-than comparison means the first college is returned when maximum pincodes are tied.

## 3. Approach B — Search by address

1. Visit the colleges in input order.
2. Compare each address with the requested address using `StringComparison.OrdinalIgnoreCase`.
3. Return the first match.
4. Return `null` if the loop finishes without a match.

The two methods are independent: failure to find the requested address does not affect the maximum-pincode result.

## 4. Dry run — sample 1

| ID | Name | Address | Pincode |
|---:|---|---|---:|
| 109 | ACT | mumbai | 695001 |
| 107 | MCE | malapuram | 612354 |
| 113 | CTE | chennai | 623145 |
| 102 | SCT | AP | 523641 |

Requested address: `AP`

- Maximum pincode: 695001, so the first result is ACT (ID 109).
- Address match: SCT (ID 102).

Expected output:

```text
id-109
name-ACT
contactNo-2500256
address-mumbai
pincode-695001
id-102
name-SCT
contactNo-2500255
address-AP
pincode-523641
```

## 5. Complexity analysis

Let (n) be the number of colleges.

| Method | Time | Extra space |
|---|---:|---:|
| `FindCollegeWithMaximumPincode` | (O(n)) | (O(1)) |
| `SearchCollegeByAddress` | (O(n)) | (O(1)) |

Each method scans the array at most once and does not create another collection.

## 6. C# concepts used

- **Class and constructor:** `College` models a college record.
- **Properties:** `get; set;` provides the required accessors with private backing fields.
- **Array:** Stores the number of colleges specified by the first input value.
- **foreach:** Searches the array without manual index management.
- **StringComparison.OrdinalIgnoreCase:** Makes address matching case-insensitive.
- **Helper method:** `PrintCollegeOrNotFound` avoids duplicating the same output logic.

## 7. Edge cases to verify

- Empty college array: both methods return `null`.
- Requested address does not exist: maximum-pincode result still prints; address search prints the not-found message.
- Address differs only in letter case: it must match.
- Two colleges share the maximum pincode: the first one in input order is returned.
- Multiple colleges have the requested address: the first one in input order is returned.
