# IPA C# Regression Testing Report

## Result

- Latest completed full regression run: [#51996926964](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996926964)
- Runtime: .NET 8
- Full project build: **Passed**
- Full regression suite: **249 passed, 7 failed**
- Dedicated scenarios passed:
  - IPA41: 7/7; IPA42: 5/5.
  - IPA43: 5/5; IPA44: 5/5; IPA45: 6/6; IPA46: 6/6; IPA48: 7/7 in [run #310](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996459685).
  - IPA49: 7/7 in [run #311](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996690943).
  - IPA50: 5/5 in [run #312](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996926964).
- The seven remaining full-suite failures are existing scenarios in IPA18 (one), IPA20 (one), IPA23 (one), IPA27 (three), and IPA28 (one). These still need separate investigation and correction.
- IPA51: .NET 8 build passed in [run #313](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51997095989); five dedicated execution scenarios are still running.
- Do not describe the full repository suite as green until the seven outstanding failures are reconciled.

## Coverage

- All **54 IPA folders available in the original Java repository** were executed through sample or edge-case inputs.
- The alternate IPA17 implementation was tested separately.
- The test suite includes original sample scenarios and targeted checks for no-match results, insufficient eligible records, second-highest selection, sorting, missing IDs, insufficient account balance, and dynamic transaction output.
- Two additional IPA01 regression cases verify case-insensitive administrator matching, integer-average behaviour, stable ordering for equal hands-on scores, the strict less-than filter, and the case where an administrator matches but no course passes the hands-on filter.
- Two additional IPA02 regression cases verify independent no-match handling for type versus brand, second-highest selection among multiple brand matches, case-insensitive searches, and stable input-order tie handling for equal prices.
- Three additional IPA03 regression cases verify the second-highest non-day-scholar when no day scholars exist, the strict score-greater-than-80 threshold, and the no-eligible-non-day-scholar case.
- Three additional IPA04 regression cases verify first-in-input tie handling for maximum pincode, case-insensitive address matching, empty-array behaviour, and independence of the two searches.
- Three additional IPA05 regression cases verify summing multiple qualifying motel room counts, case-insensitive cab-facility matching, the strict greater-than-five threshold, and the no-matching-facility result.
- Two additional IPA06 regression cases verify case-insensitive project matching with minimum-priority selection, and first-in-input handling when matching tickets have equal priority.
- Three additional IPA07 regression cases verify case-insensitive circle matching, transfer of only matching SIMs, descending rate order, no-match behaviour, and stable ordering when rates are equal.
- Two additional IPA08 regression cases verify aggregation across all hotels booked in a month, case-insensitive month/Wi-Fi matching, selection by second-highest `totalBill` rather than hotel ID, and exact month-token matching.
- Two additional IPA09 regression cases verify that title matching is case-sensitive, all tied maximum-price books are printed, and the required message appears when the requested title is absent.
- Three additional IPA10 regression cases verify exact case-sensitive branch matching, exclusion of employees who do not use company transport from the branch count, second-highest rating selection only among non-transport users, and the all-employees-use-transport case.
- Four additional IPA11 regression cases verify case-insensitive skill and level matching, the no-such-skill messages, the inclusive 20-point eligibility threshold, and rejection of a matching player with fewer than 20 points.
- Four additional IPA12 regression cases verify case-insensitive disease matching, ascending price sorting, the exact no-match message, one matching medicine, and retention of duplicate prices.
- Five additional IPA13 regression cases verify case-insensitive environment and brand matching, the exact 80% grade threshold, a below-threshold fractional percentage, missing environment and brand results, first-match behaviour for duplicate brands, and safe handling of zero tests conducted.
- Five additional IPA14 regression cases verify case-insensitive genre matching, the strict 80,000,000 budget threshold (including the exact boundary and one unit above it), empty output when no genre matches, and preservation of matching movies' input order while excluding other genres.
- Five additional IPA15 regression cases verify case-insensitive brand aggregation, the inclusive 50,000 OS-price threshold, rejection below the threshold, no matching brand, no matching OS, and successful object-to-phone-ID output.
- **IPA33:** Original samples and six added Newspaper scenarios passed in [run #51989268444](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989268444).
- **IPA34:** Original samples and seven added Player Details scenarios passed in [run #51989641213](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989641213).
- **IPA35:** Five added car-removal and renumbering scenarios passed in [run #51989965274](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51989965274).
- **IPA36:** Six added Mobile Details scenarios passed in [run #51990216923](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51990216923).
- **IPA37:** Six added Songs by Artist scenarios passed in [run #51990591193](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51990591193).
- **IPA38:** Six dedicated Headsets scenarios passed in [run #51990758586](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51990758586).
- **IPA39:** Six dedicated Vegetables scenarios passed in [run #51991458469](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51991458469).
- **IPA40:** Seven dedicated Cars scenarios passed in [run #51993152749](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51993152749).

- **IPA41:** Seven dedicated Bank Accounts scenarios passed in [run #304](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51994844773).
- **IPA42:** Five dedicated Inheritance scenarios passed in [run #304](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51994844773).
- **IPA43–IPA46:** Five, five, six and six dedicated scenarios respectively passed in [run #310](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996459685).
- **IPA48:** Seven dedicated score-validation scenarios passed in [run #310](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996459685).
- **IPA49:** Seven dedicated Bill scenarios passed in [run #311](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996690943).
- **IPA50:** Five dedicated bank-transfer scenarios passed in [run #312](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51996926964).
- **IPA51:** Five dedicated Beach scenarios are included in run #313; build passed and execution result is pending.

- IPA47 is not included because it does not exist in the original Java repository.
- The 71 standalone Practice programs are compiled as part of the project but are not all covered by individual functional regression tests.

## Known source-data qualifications

- **IPA35:** The original question's sample input removes car ID 1003, while its printed sample output still includes that car. The implementation follows the written requirement: remove the requested ID and renumber the remaining cars continuously. The test uses the requirement-consistent expected output.
- **IPA50:** The transaction timestamp is generated at runtime. Tests validate account balances, transaction code, amount, and timestamp presence rather than a fixed historical timestamp.

## Re-run locally

From the repository root:

~~~bash
dotnet build TCS-IPA-CSharp.csproj --configuration Release
bash .github/scripts/run-sample-tests.sh
~~~
