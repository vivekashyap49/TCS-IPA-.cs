# IPA08 — Hotel Management

**Original question:** [IPA8/IPA8.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA8/IPA8.txt)  
**C# implementation:** [IPA8.cs](IPA8.cs)

## 1. What the program must do

Create a `Hotel` class with six attributes:

- `hotelId` — hotel identifier (`int`)
- `hotelName` — hotel name (`string`)
- `dateOfBooking` — booking date in `dd-mon-yyyy` format (`string`)
- `noOfRoomsBooked` — number of rooms booked (`int`)
- `wifiFacility` — Wi-Fi availability option (`string`)
- `totalBill` — total bill (`double`)

Read four hotel records, then read a month and a Wi-Fi option.

Implement two static methods:

1. `noOfRoomsBookedInGivenMonth(Hotel[] hotels, string month)`
   - Add the room counts of **every** hotel booked in the requested month.
   - Compare month names without case sensitivity.
   - Return `0` when no booking matches.

2. `searchHotelByWifiOption(Hotel[] hotels, string wifiOption)`
   - Consider only hotels whose Wi-Fi option matches, ignoring case.
   - Return the **Hotel object** with the second-highest `totalBill`.
   - Return `null` when no hotel matches (the question guarantees either at least two matches or none).

The main method prints the room total or `No rooms booked in the given month`, followed by the selected hotel's ID or `No such option available`.

## 2. Two bugs in the supplied Java implementation

The Java source does not correctly implement the question:

- **Monthly total:** It returns from inside the loop after the first matching hotel. That misses later bookings in the same month.
- **Second-highest hotel:** It collects hotel IDs, sorts those IDs, and returns the second-highest ID. The requirement is to find the second-highest **total bill** and return that corresponding Hotel object.

The C# solution follows the question statement rather than reproducing either bug.

## 3. Method 1 — sum rooms for the requested month

The booking date has the structure:

```text
dd-mon-yyyy
```

For example, `11-May-2022` has `May` as its month token. Split the date at the hyphens and compare the middle token with the requested month using `StringComparison.OrdinalIgnoreCase`.

```csharp
string[] dateParts = dateOfBooking.Split('-');

bool matches = dateParts.Length == 3 &&
    string.Equals(
        dateParts[1].Trim(),
        month.Trim(),
        StringComparison.OrdinalIgnoreCase);
```

For every matching hotel, add its room count. Do not return from inside the loop.

### Dry run

| Hotel | Booking date | Rooms | Matches May? |
|---|---|---:|---|
| Best Stay | 01-Jan-2022 | 10 | No |
| Apple Stay | 12-Feb-2022 | 3 | No |
| Accord | 11-May-2022 | 5 | Yes |
| Royal Park | 22-Dec-2021 | 7 | No |

For the sample, the total is (5).

If three hotels have May bookings for 2, 4 and 3 rooms, the answer is (2 + 4 + 3 = 9).

## 4. Method 2 — find the second-highest bill

Do not sort hotel IDs. Do not sort the entire hotel array. Track the two highest bills among hotels with the requested Wi-Fi option.

Use two references:

- `highestBillHotel`
- `secondHighestBillHotel`

For each matching hotel:

1. If its bill is higher than the current highest, move the old highest into second place and make this hotel the new highest.
2. Otherwise, if its bill is higher than the current second-highest, make it the second-highest.
3. Ignore hotels whose Wi-Fi option does not match.

The question guarantees that no two hotels have the same `totalBill`, so the comparison is unambiguous.

### Dry run

Suppose the matching hotels are:

| Hotel ID | Wi-Fi | Total bill |
|---:|---|---:|
| 9000 | Yes | 30,000 |
| 100 | Yes | 15,000 |
| 500 | Yes | 5,000 |
| 700 | No | 40,000 |

Hotel 700 is excluded because its Wi-Fi option does not match.

Among the remaining hotels:

- Highest bill: 30,000 (ID 9000)
- Second-highest bill: 15,000 (ID 100)

The method returns the Hotel object with ID **100**. Notice that sorting IDs would give a different answer; the bill, not the ID, determines the result.

## 5. Step-by-step algorithm

### Monthly room total

1. If the array or month is null/blank, return 0.
2. Set `totalRooms = 0`.
3. Visit every hotel.
4. Extract the month token from its booking date.
5. If the token matches the requested month ignoring case, add `NoOfRoomsBooked`.
6. Return the accumulated total after the loop finishes.

### Second-highest bill

1. If the array or Wi-Fi option is null/blank, return null.
2. Set both highest-hotel references to null.
3. Visit every hotel.
4. Skip hotels whose Wi-Fi option does not match.
5. Update the highest and second-highest references using their `TotalBill`.
6. Return the second-highest hotel reference.

## 6. Complexity analysis

Let (n) be the number of hotels.

| Method | Time | Extra space |
|---|---:|---:|
| Monthly room total | (O(n)) | (O(1)) |
| Second-highest bill | (O(n)) | (O(1)) |

Both methods scan the hotel array once. The second method uses two references instead of creating and sorting a temporary array.

## 7. C# concepts used

- **Class and constructor:** `Hotel` represents one hotel record.
- **Private fields:** The six attributes are private.
- **Properties:** Public `get` and `set` accessors provide access to the private fields.
- **Array of objects:** `Hotel[]` stores the four hotel records.
- **foreach:** Visits each hotel without manual index management.
- **Split:** Extracts the month token from the booking date.
- **String.Equals:** Performs case-insensitive string comparison.
- **Two-reference selection:** Finds the top two bills in one pass.
- **null:** Indicates that no second-highest matching Hotel object is available.
- **InvariantCulture:** Keeps numeric parsing independent of the computer's regional settings.

## 8. Common mistakes to avoid

1. Returning immediately after the first monthly match instead of summing all matching bookings.
2. Using `Contains(month)` on the full date, which can match a partial month string.
3. Sorting hotel IDs rather than ranking by `totalBill`.
4. Returning an integer ID from the search method when the question requires a Hotel object.
5. Including hotels whose Wi-Fi option does not match.
6. Using case-sensitive comparison for month or Wi-Fi.
7. Returning the highest-bill hotel instead of the second-highest.
8. Forgetting to print the hotel ID from the returned object in `Main`.

## 9. Edge cases covered

- Multiple hotels booked in the same month: all room counts are added.
- Month and Wi-Fi input use different letter case: comparisons still work.
- Month input is only a substring of the stored month token: it does not count as a match.
- No hotel matches the month: return 0 and print the required message.
- No hotel matches the Wi-Fi option: return null and print the required message.
- Fewer than two hotels match the Wi-Fi option: return null defensively.
- The second-highest bill belongs to a hotel whose ID is not the second-highest ID: the bill, not the ID, determines the result.
}