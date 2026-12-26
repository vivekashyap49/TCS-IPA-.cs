# IPA05 — Motel

**Original question:** [IPA5/IPA5.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA5/IPA5.txt)  
**C# implementation:** [IPA5.cs](IPA5.cs)

## 1. What the program must do

Read four motel records. Each record contains:

- Motel ID
- Motel name
- Booking date
- Number of rooms booked
- Cab facility
- Total bill

Then read one requested cab-facility value and calculate the **total number of rooms** booked across all motels satisfying both conditions:

1. The motel's cab facility matches the requested value, ignoring letter case.
2. The motel has booked strictly more than five rooms.

If the total is zero, print exactly:

```text
No such rooms booked
```

Otherwise, print the total room count.

## 2. Understand the two conditions

Both conditions must be true for a motel to contribute to the answer.

```csharp
string.Equals(
    motel.CabFacility,
    check,
    StringComparison.OrdinalIgnoreCase)
&& motel.NoOfRoomsBooked > 5
```

- `OrdinalIgnoreCase` makes `Yes`, `YES` and `yes` match.
- `> 5` is a strict comparison. A motel with exactly five rooms is excluded.
- Add the number of rooms, not the number of qualifying motel records.
- The booking date and total bill are stored as required attributes, but are not used by this particular method.

## 3. Step-by-step algorithm

1. Initialize `totalRooms = 0`.
2. Visit each motel in the array.
3. Skip a null array element defensively.
4. Check whether its cab facility matches the requested value, ignoring case.
5. Check whether its room count is greater than five.
6. If both checks pass, add that motel's room count to `totalRooms`.
7. Return the accumulated total.

The method returns zero naturally when no motel qualifies.

## 4. Dry run — original sample

Requested cab facility: `Yes`

| Motel | Cab facility | Rooms booked | Qualifies? | Contribution |
|---|---|---:|---|---:|
| M&M | Yes | 5 | No — exactly 5 | 0 |
| BestStay | Yes | 3 | No — not greater than 5 | 0 |
| Novatel | Yes | 5 | No — exactly 5 | 0 |
| Chola | Yes | 7 | Yes | 7 |

Only Chola satisfies both conditions.

```text
totalRooms = 0 + 7 = 7
```

Expected output:

```text
7
```

## 5. Complexity analysis

Let (n) be the number of motel records.

| Measure | Complexity | Reason |
|---|---:|---|
| Time | (O(n)) | Each motel is checked once. |
| Extra space | (O(1)) | Only a running total and a few temporary values are used. |

No sorting, nested loop or additional collection is needed.

## 6. C# concepts used

- **Class and constructor:** `Motel` models one motel record and initializes all six attributes.
- **Properties:** `get; set;` exposes getters and setters while the compiler keeps the backing fields private.
- **Array of objects:** `Motel[]` stores the four motel records.
- **foreach:** Iterates through each motel without manually managing an index.
- **StringComparison.OrdinalIgnoreCase:** Performs case-insensitive cab-facility comparison.
- **Logical AND (`&&`):** Requires both eligibility conditions to pass.
- **Accumulator pattern:** `totalRooms += motel.NoOfRoomsBooked` adds every qualifying room count.
- **Invariant parsing:** Reads integer and decimal values consistently regardless of the computer's regional number format.

## 7. Common mistakes to avoid

1. **Counting motels instead of rooms:** If two motels qualify with 7 and 8 rooms, the answer is 15, not 2.
2. **Using `>= 5`:** The requirement is strictly greater than five. Exactly five must be excluded.
3. **Checking only the first matching motel:** All four motel records must be checked and qualifying room counts accumulated.
4. **Case-sensitive comparison:** `Yes` and `YES` must match.
5. **Using total bill in the calculation:** The total bill is an input attribute, but the method asks for the number of rooms.

## 8. Additional edge cases

- Two or more motels qualify: add all their room counts.
- A motel has six rooms and a matching cab facility: include six.
- A motel has exactly five rooms and a matching cab facility: exclude it.
- Room count is greater than five but cab facility does not match: exclude it.
- No motel satisfies both conditions: return zero and print the not-found message.
- Requested cab facility differs only in letter case: it must still match.
