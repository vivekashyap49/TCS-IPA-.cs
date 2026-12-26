# C# Solution Quality Rewrite Tracker

**Question source:** [Arijit-SE/Java-Solutions-TCS-IPA-Questions](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions)  
**Target repository:** [vivekashyap49/TCS-IPA-.cs](https://github.com/vivekashyap49/TCS-IPA-.cs)

This tracker records the quality rewrite, not merely whether a Java file has a C# counterpart. A folder is marked complete only after its solution has been reviewed against the source question, rewritten in C#, documented, and verified.

## Quality standard for each IPA

- Read the original question and sample cases from the source repository.
- Rebuild the solution in clear, idiomatic C#; do not mechanically translate Java syntax.
- Preserve the question's required method behaviour and exact output messages.
- Add a `SOLUTION.md` with problem summary, approach, dry run, complexity, C# concepts, and edge cases.
- Test original samples and meaningful edge cases.
- Compile the repository with .NET 8 and run the regression suite before marking the batch verified.

## IPA folder progress

- [x] **IPA01 — Course Program**: rewritten and documented. Included in the successful .NET 8 build and 94-scenario regression run [#51968999642](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51968999642).
- [x] **IPA02 — Footwear**: rewritten and documented. Corrected the first-match bug; the second-highest matching object is found in one pass. Included in the same 94-scenario passing run.
- [x] **IPA03 — Student**: rewritten and documented. Added a one-pass second-highest non-day-scholar search; clarified the contradictory null condition in the source statement. Included in the same 94-scenario passing run.
- [x] **IPA04 — College**: rewritten and documented. Verified maximum-pincode selection, first-match tie behaviour, case-insensitive address search and empty-array handling. Included in the same 94-scenario passing run.
- [x] **IPA05 — Motel**: rewritten and documented. Sums rooms from all qualifying motels; tested case-insensitive matching, the strict greater-than-five rule and no-match behaviour. Included in the same 94-scenario passing run.
- [x] **IPA06 — Rapid Response Team**: rewritten and documented. Uses a one-pass minimum-priority search with case-insensitive project matching; tested original samples, no-match behaviour, project filtering and equal-priority tie handling in the 94-scenario passing run [#51968999642](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51968999642).
- [x] **IPA07 — SIM Circle Transfer**: rewritten and documented. Implements the question's `Solution.transferCustomerCircle` method, performs case-insensitive matching, updates only matching SIMs, and returns them in descending rate order. Original sample plus three edge-case tests passed in run [#51968999642](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51968999642).
- [x] **IPA08 — Hotel Management**: rewritten and documented. Fixed the early return in monthly room aggregation and selected the second-highest matching Hotel by `totalBill` (not hotel ID). Uses one-pass (O(n)) selection, exact month-token matching and case-insensitive comparisons. Original samples plus two added edge cases passed in run [#51969605047](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51969605047).
- [x] **IPA09 — Book Management**: rewritten and documented. Uses case-sensitive exact title matching, prints the required no-match message, and returns all books tied at the maximum price to match the supplied sample. Original sample plus two added edge-case tests passed in run [#51970196060](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51970196060).
- [x] **IPA10 — Employee Transport Management**: rewritten and documented. Counts company-transport employees with exact case-sensitive branch matching and finds the second-highest rating only among employees who do not use company transport, using a one-pass algorithm. Original sample plus three added edge cases passed in run [#51970846739](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51970846739).
- [x] **IPA11 — Player Points**: rewritten and documented. Sums points for every case-insensitive skill match and returns the matching Player object only when skill and level both match case-insensitively and points are at least 20. Preserves the Java method's (skill, level) parameter order while following the question's required Player-object return type. Original sample plus four edge-case checks passed in run [#51971770686](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51971770686).
- [x] **IPA12 — Medicine Prices**: rewritten in idiomatic C# and documented. Collects every medicine price matching the requested disease with case-insensitive comparison, sorts the complete result in ascending order, preserves duplicate prices, and returns null when no medicine matches. Original sample plus four edge-case tests passed in run [#51972426934](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51972426934).
- [x] **IPA13 — Autonomous Car**: rewritten in idiomatic C# and documented. Implements the written question's single-object return contract for `updateCarGrade()` (first matching brand), while noting that the supplied Java implementation instead returns an array of all matching cars. Environment and brand comparisons are case-insensitive; grade uses the integer percentage threshold of 80. Original sample plus five edge-case tests passed in run [#51974224582](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51974224582).
- [x] **IPA14 — Movie**: rewritten in idiomatic C# and documented. `getMovieByGenre()` returns every matching `Movie` object using case-insensitive genre matching and preserves input order. The main method classifies each match using the strict `budget > 80,000,000` threshold. The guide explains that the question requires `Movie[]` while the Java implementation returns `String[]` labels; the C# solution follows the written contract. Original sample plus five edge-case tests passed in run [#51975280088](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51975280088).
- [x] **IPA15 — Phone**: rewritten in idiomatic C# and documented. `findPriceForGivenBrand()` sums every case-insensitive brand match; `getPhoneIdBasedOnOs()` returns the qualifying `Phone` object when the OS matches case-insensitively and price is at least 50,000, otherwise `null`. The guide records the Java source's integer-ID return versus the question's object return and its no-brand message wording discrepancy. Original sample plus five edge-case tests passed in run [#51975919596](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51975919596).
- [ ] **IPA16 — Naval Vessel**: solution and detailed guide rewritten; original sample, classification-boundary, no-match, and zero-planned-voyage tests added. Execution/compilation verification is pending, so this folder is not yet marked complete.
- [ ] **IPA17 — Student by Grade and Month**: main and loop-based alternate solutions rewritten; detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA18 — Antenna**: rewritten in idiomatic C# with the two required methods, stable ascending VSWR sorting, strict threshold filtering, case-insensitive name search, detailed guide, and four regression scenarios. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA19 — Flower**: rewritten to return the required Flower object (rather than the Java source's integer ID), with one-pass minimum selection, strict rating > 3, case-insensitive type matching, detailed guide, and four regression scenarios. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA20 — Engine**: rewritten with a double-precision average and sorted case-insensitive name search; corrected the missing no-name output in the Java main; detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA21 — Fruits**: rewritten to return the required Fruits object (rather than the Java source's integer ID), using one-pass maximum selection with strict rating > threshold; detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA22 — Associates**: rewritten using a one-pass List-based filter; case-insensitive technology matching, experience divisible by five, original order preserved, null on no matches; detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA23 — Institution**: rewritten to return one Institution object per the written contract, calculate and assign grade in the method, sum all clearance counts by case-insensitive location, and use floating-point rating arithmetic. Fixed the repository-wide compile blocker caused by calling nonexistent `getName()` instead of `getInstitutionName()`. Detailed guide and four regression scenarios are in place; awaiting a clean .NET 8 build and execution verification.
- [ ] **IPA24 — Inventory**: rewritten with one-pass List filtering, inclusive threshold limit, correct status boundaries and correction of Java's `Critical Falling` typo to the question's `Critical Filling`. Detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA25 — Cinema**: rewritten to return the required Cinema object/null, calculate average across all matching directors with case-insensitive matching, enforce exact rating/budget/factor conditions, and guard rating zero. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA26 — Player Average Runs**: rewritten with floating-point average (fixes integer-division bug), target-inclusive filtering, zero-match protection, and grade boundaries for fractional averages. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA27 — SIM Match and Sort**: rewritten with case-insensitive circle matching, strict search-rate comparison, descending balance sort, stable ordering for ties, and null on no matches. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA28 — Team**: rewritten with dynamic team count, case-insensitive country match, strict runs threshold, first-qualifying-object return, exact output and no-match message. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA29 — Calculate Interest**: rewritten without Java Scanner/compatibility helpers, with private Account fields, invariant numeric parsing and exact three-decimal output. Documented the source-question ambiguity: the original Java formula ignores balance and is intentionally preserved. Four regression scenarios added; awaiting .NET 8 compile and execution verification.
- [ ] **IPA30 — Documents with Odd Pages**: rewritten using LINQ filtering and ascending ID sort, returns null when no odd-page documents exist, preserves exact no-result output, and removes Java Scanner/JavaCompat helpers. Detailed guide and four regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA31 — Music Playlists**: rewritten to match the stated `findAvgOfCount` and `sortTypeByDuration` contracts. Uses integer average, returns sorted `Music[]`, fixes duplicate records for equal durations, preserves sample punctuation, and removes Java Scanner/JavaCompat helpers. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [ ] **IPA32 — Travel Agencies**: rewritten against the question text and four-record sample. Corrected Java's three-record input bug, uses private fields, case-insensitive package comparison, checks flight facility and registration number, and avoids inventing a no-match message. Detailed guide and five regression scenarios added. Awaiting .NET 8 compile and execution verification.
- [x] **IPA33 — Newspaper**: rewritten against the original question and sample output. Sums every matching publication-year price, performs case-insensitive name search, returns the Newspaper object/null, uses private fields and line-based input, removes Scanner/JavaCompat, and corrects the sample output labels. Original samples plus all six added regression scenarios passed in [run #51989268444](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989268444).
- [x] **IPA34 — Player Details**: rewritten against the original question and Java source. Filters all players by case-insensitive country and strict runs-scored threshold, returns the matching Player3 array/null, sorts names in stable case-insensitive dictionary order, uses private fields and line-based input, and removes Scanner/JavaCompat. Original samples plus all seven added regression scenarios passed in [run #51989641213](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989641213).
- [x] **IPA35 — Remove and Rearrange Cars**: rewritten against the written requirements and original sample input. Removes the requested ID, preserves remaining order, renumbers continuously from the first original ID, returns null only when the ID is absent, and fixes the Java main's mismatched ID/name printing. Documents the source sample's inconsistency (input removes 1003, printed output corresponds to 1005). All five added regression scenarios passed in [run #51989965274](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989965274).
- [x] **IPA36 — Mobile Details**: rewritten with case-insensitive brand totals and a one-pass second-distinct-minimum calculation. Returns every mobile at that price, handles duplicate minimums/all-equal prices safely, preserves input order, and avoids sorting/mutating the input array. All six added regression scenarios passed in [run #51990216923](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51990216923).
- [x] **IPA37 — Songs by Artist**: rewritten with private Song fields, case-insensitive artist filtering, double-precision duration totals, stable ascending duration sorting, null on no matches, and invariant decimal output. Removes Scanner/JavaCompat and avoids mutating the input array. All six added regression scenarios passed in [run #51990591193](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51990591193).
- [ ] **IPA38 — Headsets**: rewritten with case-insensitive brand totals and O(n) second-lowest headset selection. Checks availability only after selecting the second-lowest overall (does not skip an unavailable second-lowest), handles short/null arrays, and avoids sorting/mutating input. Detailed guide and six regression scenarios added; awaiting .NET 8 build and execution verification.
- [ ] IPA39
- [ ] IPA40
- [ ] IPA41
- [ ] IPA42
- [ ] IPA43
- [ ] IPA44
- [ ] IPA45
- [ ] IPA46
- [ ] IPA48
- [ ] IPA49
- [ ] IPA50
- [ ] IPA51
- [ ] IPA52
- [ ] IPA53
- [ ] IPA54
- [ ] IPA55
**IPA47:** not present in the question-source repository; it will not be invented.

## Standalone practice programs

- [ ] Review and rewrite all 71 standalone practice programs under `Practice/`, using the matching source-repository files as the only question/behaviour reference.

## Verification baseline

The existing repository-wide suite currently has 126 passing scenarios across the 54 available IPA folders and the alternate IPA17 solution. This is a useful regression baseline, but it does **not** mean all remaining solutions have been quality-rewritten. As each folder is rewritten, its own samples and edge cases must be checked and the regression suite kept green.
