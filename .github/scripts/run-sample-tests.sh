#!/usr/bin/env bash
set -euo pipefail
export DOTNET_NOLOGO=1
export DOTNET_CLI_TELEMETRY_OPTOUT=1

PASS_COUNT=0
FAIL_COUNT=0

run_sample() {
    local name="$1"
    local source_file="$2"
    local expected="$3"
    local temp_dir actual
    temp_dir="$(mktemp -d)"
    cat > "$temp_dir/Sample.csproj" <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>disable</Nullable>
  </PropertyGroup>
</Project>
EOF
    cp "$source_file" "$temp_dir/Program.cs"
    if ! actual="$(dotnet run --project "$temp_dir/Sample.csproj" --configuration Release --verbosity quiet 2>&1)"; then
        echo "FAIL: $name (execution/compile error)"
        printf '%s\n' "$actual" | tail -30
        FAIL_COUNT=$((FAIL_COUNT+1))
        rm -rf "$temp_dir"
        return 0
    fi
    if [[ "$actual" != "$expected" ]]; then
        echo "FAIL: $name (output mismatch)"
        printf 'EXPECTED:\n%s\nACTUAL:\n%s\n' "$expected" "$actual"
        FAIL_COUNT=$((FAIL_COUNT+1))
    else
        echo "PASS: $name"
        PASS_COUNT=$((PASS_COUNT+1))
    fi
    rm -rf "$temp_dir"
}

run_input_sample() {
    local name="$1"
    local source_file="$2"
    local expected="$3"
    local temp_dir actual
    temp_dir="$(mktemp -d)"
    cat > "$temp_dir/Sample.csproj" <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>disable</Nullable>
  </PropertyGroup>
</Project>
EOF
    cp "$source_file" "$temp_dir/Program.cs"
    local input_file="$temp_dir/input.txt"
    cat > "$input_file"
    if ! actual="$(dotnet run --project "$temp_dir/Sample.csproj" --configuration Release --verbosity quiet < "$input_file" 2>&1)"; then
        echo "FAIL: $name (execution/compile error)"
        printf '%s\n' "$actual" | tail -30
        FAIL_COUNT=$((FAIL_COUNT+1))
    elif [[ "$actual" != "$expected" ]]; then
        echo "FAIL: $name (output mismatch)"
        printf 'EXPECTED:\n%s\nACTUAL:\n%s\n' "$expected" "$actual"
        FAIL_COUNT=$((FAIL_COUNT+1))
    else
        echo "PASS: $name"
        PASS_COUNT=$((PASS_COUNT+1))
    fi
    rm -rf "$temp_dir"
}

run_contains() {
    local name="$1"
    local source_file="$2"
    local input_file="$3"
    shift 3
    local temp_dir actual pattern
    temp_dir="$(mktemp -d)"
    cat > "$temp_dir/Sample.csproj" <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>disable</Nullable>
  </PropertyGroup>
</Project>
EOF
    cp "$source_file" "$temp_dir/Program.cs"
    if ! actual="$(dotnet run --project "$temp_dir/Sample.csproj" --configuration Release --verbosity quiet < "$input_file" 2>&1)"; then
        echo "FAIL: $name (execution/compile error)"
        printf '%s\n' "$actual" | tail -30
        FAIL_COUNT=$((FAIL_COUNT+1))
    else
        local failed=0
        for pattern in "$@"; do
            if ! grep -Fq -- "$pattern" <<< "$actual"; then
                echo "FAIL: $name (missing expected output: $pattern)"
                failed=1
            fi
        done
        if [[ $failed -eq 0 ]]; then
            echo "PASS: $name"
            PASS_COUNT=$((PASS_COUNT+1))
        else
            printf 'ACTUAL:\n%s\n' "$actual"
            FAIL_COUNT=$((FAIL_COUNT+1))
        fi
    fi
    rm -rf "$temp_dir"
}

# IPA01 - Course
run_input_sample "IPA01 sample 1" "IPA01/courseProgram.cs" $'35\nkubernetes\nApache Spark\ncassandra' <<'INPUT'
111
kubernetes
Nisha
40
10
321
cassandra
Roshini
30
15
457
Apache Spark
Nisha
30
12
987
site core
Tirth
50
20
Nisha
17
INPUT
run_input_sample "IPA01 no-match" "IPA01/courseProgram.cs" $'No Course found\nNo Course found with mentioned attributes.' <<'INPUT'
111
kubernetes
Nisha
40
10
321
cassandra
Roshini
30
15
457
Apache Spark
Nisha
30
12
987
site core
Tirth
50
20
Shubhamk
5
INPUT

# IPA02 - Footwear
run_input_sample "IPA02 sample 1" "IPA02/footwearProgram.cs" $'3\n99\nreebok\n5666' <<'INPUT'
100
Sketchers
sneekers
12345
103
Puma
running shoes
10099
102
reebok
Running shoes
5667
101
Reebok
running shoes
5656
99
reebok
floaters
5666
Running shoes
reebok
INPUT
run_input_sample "IPA02 no-match" "IPA02/footwearProgram.cs" $'Footwear not available\nBrand not available' <<'INPUT'
100
Puma
sneekers
12345
101
Puma
sneekers
10099
102
Puma
sneekers
5000
102
Reebok
sneekers
8000
104
Puma
floaters
2000
running shoes
bata
INPUT

# IPA03 - Student
run_input_sample "IPA03 sample" "IPA03/IPA3.cs" $'2\n1002#Preeti#70.0' <<'INPUT'
1001
Ashwa
IT
85
true
1002
Preeti
IT
70
false
1003
Uma
ECE
85
false
1004
Akash
EEE
90
true
INPUT

# IPA04 - College
run_input_sample "IPA04 sample" "IPA04/IPA4.cs" $'id-109\nname-ACT\ncontactNo-2500256\naddress-mumbai\npincode-695001\nid-102\nname-SCT\ncontactNo-2500255\naddress-AP\npincode-523641' <<'INPUT'
4
109
ACT
2500256
mumbai
695001
107
MCE
2500254
malapuram
612354
113
CTE
2500252
chennai
623145
102
SCT
2500255
AP
523641
AP
INPUT

# IPA05 - Motel
run_input_sample "IPA05 sample" "IPA05/IPA5.cs" $'7' <<'INPUT'
1001
M&M
01-Dec-2022
5
Yes
30000
1002
BestStay
10-Jan-2022
3
Yes
27000
1003
Novatel
11-Jun-2022
5
Yes
25000
1004
Chola
01-Sep-2022
7
Yes
72000
Yes
INPUT

run_input_sample "IPA05 sum all matching motel room counts" "IPA05/IPA5.cs" $'15' <<'INPUT'
2001
MotelA
01-Jan-2022
7
YES
10000
2002
MotelB
02-Jan-2022
8
yes
12000
2003
MotelC
03-Jan-2022
5
Yes
9000
2004
MotelD
04-Jan-2022
9
No
15000
yes
INPUT

run_input_sample "IPA05 exactly five rooms does not qualify" "IPA05/IPA5.cs" 'No such rooms booked' <<'INPUT'
3001
MotelA
01-Jan-2022
5
Yes
10000
3002
MotelB
02-Jan-2022
4
Yes
12000
3003
MotelC
03-Jan-2022
5
Yes
9000
3004
MotelD
04-Jan-2022
8
No
15000
YES
INPUT

run_input_sample "IPA05 no matching cab facility" "IPA05/IPA5.cs" 'No such rooms booked' <<'INPUT'
4001
MotelA
01-Jan-2022
7
No
10000
4002
MotelB
02-Jan-2022
8
No
12000
4003
MotelC
03-Jan-2022
9
No
9000
4004
MotelD
04-Jan-2022
6
No
15000
Yes
INPUT

# IPA06 - Rapid response team
run_input_sample "IPA06 sample 1" "IPA06/IPA6.cs" $'234\nSathish\nAkshaya' <<'INPUT'
123
Velantish
Mani
3
Xperience
234
Sathish
Akshaya
1
AIG
345
John
Jack
2
AIG
456
Bhuvi
Jack
5
AIG
AIG
INPUT
run_input_sample "IPA06 no-match" "IPA06/IPA6.cs" $'No such ticket.' <<'INPUT'
123
Velantish
Mani
3
Xperience
234
Sathish
Akshaya
1
AIG
345
John
Jack
2
AIG
456
Bhuvi
Jack
5
AIG
Xplore
INPUT

run_input_sample "IPA06 case-insensitive project and smallest priority" "IPA06/IPA6.cs" $'30\nReporterC\nAssigneeC' <<'INPUT'
10
ReporterA
AssigneeA
1
Other
20
ReporterB
AssigneeB
4
AIG
30
ReporterC
AssigneeC
2
aig
40
ReporterD
AssigneeD
3
AIG
AiG
INPUT

run_input_sample "IPA06 equal priority keeps first matching ticket" "IPA06/IPA6.cs" $'71\nFirst Reporter\nFirst Assignee' <<'INPUT'
71
First Reporter
First Assignee
1
AIG
72
Second Reporter
Second Assignee
1
aig
73
Other Reporter
Other Assignee
1
Other
74
Fourth Reporter
Fourth Assignee
2
AIG
AIG
INPUT

# IPA07 - SIM circle transfer
run_input_sample "IPA07 sample" "IPA07/IPA7.cs" $'4 kiran KOL 2.2\n5 vijay KOL 1.8\n2 chetan KOL 1.6' <<'INPUT'
1
raj
100
1.5
KOL
2
chetan
200
1.6
AHD
3
asha
150
1.7
MUM
4
kiran
50
2.2
AHD
5
vijay
130
1.8
AHD
AHD
KOL
INPUT


run_input_sample "IPA07 case-insensitive circle transfer and descending sort" "IPA07/IPA7.cs" $'2 B KOL 3.2\n4 D KOL 2.5\n5 E KOL 1.8\n1 A KOL 1.5' <<'INPUT'
1
A
10
1.5
AHD
2
B
20
3.2
AHD
3
C
30
2.1
KOL
4
D
40
2.5
ahd
5
E
50
1.8
AHD
AhD
KOL
INPUT

run_input_sample "IPA07 no SIM in requested circle" "IPA07/IPA7.cs" '' <<'INPUT'
1
A
10
1.5
AHD
2
B
20
3.2
AHD
3
C
30
2.1
KOL
4
D
40
2.5
ahd
5
E
50
1.8
AHD
XXX
KOL
INPUT

run_input_sample "IPA07 equal rates retain input order" "IPA07/IPA7.cs" $'1 First KOL 2.5\n2 Second KOL 2.5' <<'INPUT'
1
First
10
2.5
AHD
2
Second
20
2.5
ahd
3
Other
30
9.9
MUM
4
Fourth
40
1.2
KOL
5
Fifth
50
0.8
DEL
AHD
KOL
INPUT

# IPA08 - Hotel
run_input_sample "IPA08 sample 1" "IPA08/IPA8.cs" $'5\n103' <<'INPUT'
101
Best Stay
01-jan-2022
10
Yes
20000
102
Apple Stay
12-Feb-2022
3
Yes
4000
103
Accord
11-May-2022
5
Yes
15000
104
Royal Park
22-Dec-2021
7
Yes
12000
May
Yes
INPUT
run_input_sample "IPA08 no-match" "IPA08/IPA8.cs" $'No rooms booked in the given month\nNo such option available' <<'INPUT'
101
Best Stay
01-jan-2022
10
Yes
20000
102
Apple Stay
12-Feb-2022
3
Yes
4000
103
Accord
11-May-2022
5
Yes
15000
104
Royal Park
22-Dec-2021
7
Yes
12000
May1
Yes1
INPUT

run_input_sample "IPA08 sum all matching months and select second-highest bill" "IPA08/IPA8.cs" $'9\n100' <<'INPUT'
9000
High Bill
01-May-2022
2
Yes
30000
100
Second Bill
02-MAY-2022
4
YES
15000
500
Low Bill
03-may-2022
3
Yes
5000
700
Other Wifi
04-Jun-2022
8
No
40000
mAy
yEs
INPUT
run_input_sample "IPA08 match the exact month token, not a substring" "IPA08/IPA8.cs" $'No rooms booked in the given month\n2' <<'INPUT'
1
May Hotel
01-May-2022
10
Yes
4000
2
January Hotel
02-Jan-2022
3
Yes
3000
3
February Hotel
03-Feb-2022
4
Yes
2000
4
December Hotel
04-Dec-2022
7
Yes
1000
ay
YES
INPUT

# IPA09 - Book
run_input_sample "IPA09 sample" "IPA09/IPA9.cs" $'1 Bengali\n3 History\n2\n456' <<'INPUT'
1
845
Bengali
Arijit
525.50
2
456
English
Raju
412.30
3
1022
History
Kaka
525.50
4
125
geography
MN
524
English
INPUT

# IPA09 - Book Management
run_input_sample "IPA09 case-sensitive search and tied maximum prices" "IPA09/IPA9.cs" $'1 Alpha\n2 Beta\n3\n300' <<'INPUT'
1
100
Alpha
Writer A
10
2
200
Beta
Writer B
10
3
300
alpha
Writer C
9
4
400
Gamma
Writer D
8
alpha
INPUT

run_input_sample "IPA09 title not found prints required message" "IPA09/IPA9.cs" $'11 Data Structures\nNo Book found with mentioned attribute.' <<'INPUT'
11
100
Data Structures
Author A
100.25
12
200
Algorithms
Author B
80.50
13
300
Operating Systems
Author C
90.75
14
400
Networks
Author D
70
Missing
INPUT

# IPA10 - Employee transport
run_input_sample "IPA10 sample" "IPA10/IPA10.cs" $'2\n1003\nUma' <<'INPUT'
1001
Ashwa
IT
5
true
1002
Preeti
IT
4
true
1003
Uma
Admin
3
false
1004
Akash
Hardware
4.5
false
IT
INPUT

# IPA10 - Employee transport
run_input_sample "IPA10 sample" "IPA10/IPA10.cs" $'2\n1003\nUma' <<'INPUT'
1001
Ashwa
IT
5
true
1002
Preeti
IT
4
true
1003
Uma
Admin
3
false
1004
Akash
Hardware
4.5
false
IT
INPUT

run_input_sample "IPA10 case-sensitive branch search" "IPA10/IPA10.cs" $'No such Employees\n1003\nUma' <<'INPUT'
1001
Ashwa
IT
5
true
1002
Preeti
IT
4
true
1003
Uma
Admin
3
false
1004
Akash
Hardware
4.5
false
it
INPUT

run_input_sample "IPA10 count excludes employees not using company transport" "IPA10/IPA10.cs" $'2\n1003\nC' <<'INPUT'
1001
A
IT
5
true
1002
B
IT
4
false
1003
C
Admin
3
false
1004
D
IT
4.5
true
IT
INPUT

run_input_sample "IPA10 all employees use company transport" "IPA10/IPA10.cs" $'2\nAll Employees using company transport' <<'INPUT'
1001
A
IT
5
true
1002
B
IT
4
true
1003
C
Admin
3
true
1004
D
Hardware
4.5
true
IT
INPUT

# IPA11 - Player points
run_input_sample "IPA11 sample" "IPA11/IPA11.cs" $'45\n102' <<'INPUT'
101
Cricket
Basic
20
102
Cricket
Intermediate
25
111
Football
Intermediate
50
113
BaseBall
Advanced
100
Cricket
Intermediate
INPUT

# IPA11 - Player points
run_input_sample "IPA11 sample" "IPA11/IPA11.cs" $'45\n102' <<'INPUT'
101
Cricket
Basic
20
102
Cricket
Intermediate
25
111
Football
Intermediate
50
113
BaseBall
Advanced
100
Cricket
Intermediate
INPUT

run_input_sample "IPA11 case-insensitive skill and level matching" "IPA11/IPA11.cs" $'45\n102' <<'INPUT'
101
Cricket
Basic
20
102
Cricket
Intermediate
25
111
Football
Intermediate
50
113
BaseBall
Advanced
100
cRiCkEt
iNtErMeDiAtE
INPUT

run_input_sample "IPA11 skill not available" "IPA11/IPA11.cs" $'The given Skill is not available\nNo player is available with specified level, skill and eligibility points' <<'INPUT'
101
Cricket
Basic
20
102
Cricket
Intermediate
25
111
Football
Intermediate
50
113
BaseBall
Advanced
100
Hockey
Intermediate
INPUT

run_input_sample "IPA11 points threshold is inclusive at 20" "IPA11/IPA11.cs" '30
101' <<'INPUT'
101
Cricket
Intermediate
20
102
Cricket
Basic
10
111
Football
Intermediate
50
113
BaseBall
Advanced
100
Cricket
Intermediate
INPUT
run_input_sample "IPA11 matching player below eligibility threshold" "IPA11/IPA11.cs" $'29\nNo player is available with specified level, skill and eligibility points' <<'INPUT'
101
Cricket
Basic
19
102
Cricket
Advanced
10
111
Football
Advanced
50
113
Tennis
Intermediate
30
Cricket
Advanced
INPUT

# IPA12 - Medicine prices
run_input_sample "IPA12 sample" "IPA12/IPA12.cs" $'100\n200' <<'INPUT'
dolo650
FAC124W
fever
100
paracetamol
PAC545B
bodypain
150
almox
ALM747S
fever
200
aspirin
ASP849Q
flu
250
fever
INPUT

# IPA12 - Medicine prices
run_input_sample "IPA12 case-insensitive disease matching and ascending sort" "IPA12/IPA12.cs" $'100\n200\n300' <<'INPUT'
A
B1
Fever
300
B
B2
flu
100
C
B3
FEVER
100
D
B4
fever
200
fEvEr
INPUT

run_input_sample "IPA12 no matching disease" "IPA12/IPA12.cs" 'No medicine found' <<'INPUT'
A
B1
fever
100
B
B2
bodypain
150
C
B3
flu
200
D
B4
cold
250
migraine
INPUT

run_input_sample "IPA12 exactly one matching medicine" "IPA12/IPA12.cs" '450' <<'INPUT'
A
B1
fever
450
B
B2
bodypain
150
C
B3
flu
200
D
B4
cold
250
FEVER
INPUT

run_input_sample "IPA12 duplicate prices are retained after sorting" "IPA12/IPA12.cs" $'100\n100\n200' <<'INPUT'
A
B1
flu
200
B
B2
flu
100
C
B3
flu
100
D
B4
fever
50
FLU
INPUT

# IPA13 - Autonomous car
run_input_sample "IPA13 sample" "IPA13/IPA13.cs" $'1900\nMercedez::B2' <<'INPUT'
100
Tesla
1000
500
Hills
200
Ford
2000
1500
Desert
300
Royce
3000
1700
Hills
400
Mercedez
1000
400
Desert
Desert
Mercedez
INPUT

run_input_sample "IPA13 case-insensitive environment and brand; exact 80 percent grade" "IPA13/IPA13.cs" $'23\nTesla::A1' <<'INPUT'
1
Tesla
10
8
Hills
2
Ford
100
20
Desert
3
BMW
20
15
HILLS
4
Audi
10
5
Desert
hills
TESLA
INPUT

run_input_sample "IPA13 no matching environment and 79.9 percent grade" "IPA13/IPA13.cs" $'There are no tests passed in this particular environment\nFord::B2' <<'INPUT'
1
Ford
1000
799
Desert
2
Tesla
100
50
Hills
3
BMW
100
70
Hills
4
Audi
100
60
Hills
Mountain
FORD
INPUT

run_input_sample "IPA13 no matching brand" "IPA13/IPA13.cs" $'45\nNo Car is available with the specified brand' <<'INPUT'
1
Ford
100
10
Desert
2
Tesla
100
20
Desert
3
BMW
100
5
Hills
4
Audi
100
15
Desert
DESERT
Toyota
INPUT

run_input_sample "IPA13 duplicate brand returns first matching car" "IPA13/IPA13.cs" $'16\nTesla::B2' <<'INPUT'
1
Tesla
10
7
Track
2
tesla
10
9
Track
3
Ford
10
5
Road
4
BMW
10
4
Road
TRACK
TESLA
INPUT

run_input_sample "IPA13 zero tests conducted does not divide by zero" "IPA13/IPA13.cs" $'There are no tests passed in this particular environment\nNo Car is available with the specified brand' <<'INPUT'
1
Tesla
0
0
Hills
2
Ford
10
0
Hills
3
BMW
10
0
Road
4
Audi
10
0
Road
Desert
TESLA
INPUT

# IPA14 - Movie
run_input_sample "IPA14 sample" "IPA14/IPA14.cs" $'High Budget Movie\nHigh Budget Movie' <<'INPUT'
aaa
Marvel
Action
250000000
bbb
Marvel
Comedy
25000000
ccc
Marvel
Comedy
2000000
ddd
Marvel
Action
300000000
Action
INPUT

# IPA14 - Movie
run_input_sample "IPA14 case-insensitive genre" "IPA14/IPA14.cs" $'High Budget Movie\nHigh Budget Movie' <<'INPUT'
aaa
Marvel
Action
250000000
bbb
Marvel
Comedy
25000000
ccc
Marvel
Comedy
2000000
ddd
Marvel
Action
300000000
aCtIoN
INPUT

run_input_sample "IPA14 exact threshold and below threshold are low budget" "IPA14/IPA14.cs" $'Low Budget Movie\nLow Budget Movie' <<'INPUT'
aaa
Marvel
Action
80000000
bbb
Marvel
Action
79999999
ccc
Marvel
Comedy
90000000
ddd
Marvel
Drama
100000000
ACTION
INPUT

run_input_sample "IPA14 one unit above threshold is high budget" "IPA14/IPA14.cs" $'High Budget Movie' <<'INPUT'
aaa
Marvel
Action
80000001
bbb
Marvel
Comedy
25000000
ccc
Marvel
Comedy
2000000
ddd
Marvel
Drama
300000000
action
INPUT

run_input_sample "IPA14 no matching genre prints nothing" "IPA14/IPA14.cs" '' <<'INPUT'
aaa
Marvel
Action
250000000
bbb
Marvel
Comedy
25000000
ccc
Marvel
Comedy
2000000
ddd
Marvel
Drama
300000000
Horror
INPUT

run_input_sample "IPA14 returns every match in input order and skips other genres" "IPA14/IPA14.cs" $'High Budget Movie\nLow Budget Movie' <<'INPUT'
aaa
Studio A
Sci-Fi
80000001
bbb
Studio B
Action
250000000
ccc
Studio C
sci-fi
80000000
ddd
Studio D
Comedy
10000000
SCI-FI
INPUT


# IPA16 - Naval Vessel
run_input_sample "IPA16 original sample" "IPA16/IPA16.cs" 
run_input_sample "IPA15 sample" "IPA15/IPA15.cs" $'The given Brand is not available\n222' <<'INPUT'
111
iOS
Apple
30000
222
android
Samsung
50000
333
Symbian
HTC
12000
444
Paranoid
HTC
89000
Blackberry
aNdRoid
INPUT

# IPA15 additional regression cases
run_input_sample "IPA15 case-insensitive brand sum and exact OS price threshold" "IPA15/IPA15.cs" $'37000\n300' <<'INPUT'
100
Android
Acme
12000
200
iOS
acme
25000
300
Symbian
Other
50000
400
Paranoid
Other
70000
ACME
sYmBiAn
INPUT

run_input_sample "IPA15 no matching brand and OS price below threshold" "IPA15/IPA15.cs" $'The given Brand is not available\nNo phones are available with specified os and price range' <<'INPUT'
101
Android
Samsung
49999
102
iOS
Apple
30000
103
Symbian
Nokia
20000
104
Paranoid
HTC
60000
Blackberry
ANDROID
INPUT

run_input_sample "IPA15 matching brand sum but OS price below threshold" "IPA15/IPA15.cs" $'50000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
HTC
30000
222
iOS
HTC
20000
333
Symbian
Apple
49999
444
Paranoid
Samsung
89000
htc
SYMBIAN
INPUT

run_input_sample "IPA15 matching OS above threshold and brand total" "IPA15/IPA15.cs" $'30000\n444' <<'INPUT'
111
Android
Apple
10000
222
iOS
Apple
20000
333
Symbian
Samsung
49999
444
Paranoid
HTC
50001
APPLE
paranoid
INPUT

run_input_sample "IPA15 no matching OS but matching brand" "IPA15/IPA15.cs" $'70000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
Samsung
30000
222
iOS
Samsung
40000
333
Symbian
Apple
50000
444
Paranoid
HTC
60000
sAmSuNg
Windows
INPUT

# IPA16 - Naval vessel
run_input_sample "IPA16 sample" "IPA16/IPA16.cs" $'300\nYashwin%Inspirer' <<'INPUT'
111
Rojer
100
100
Passenger
222
Kalam
200
100
Goods
333
Yashwin
400
300
Army
444
Thanishwini
500
500
Welfare
75
Army
INPUT

# IPA17 - Student by grade and month
run_input_sample "IPA17 sample 1" "IPA17/IPA17.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT
run_input_sample "IPA17 no-match" "IPA17/IPA17.cs" $'No student found' <<'INPUT'
111
Sohel
Math
B
22/09/2022
101
Priyanka
English
A
30/03/2022
107
Gopa
History
C
12/05/2022
105
Kamal
Physics
A
27/03/2022
A
7
INPUT
run_input_sample "IPA17 alternate sample" "IPA17/IPA17_AnotherSolution.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT

# IPA18 - Antenna
run_input_sample "IPA18 sample 1" "IPA18/IPA18.cs" $'333\nTeju\nHema' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
0.5
INPUT
run_input_sample "IPA18 no-match" "IPA18/IPA18.cs" $'There is no antenna with given parameter\nNo Antenna found' <<'INPUT'
111
Reconfigurable
Hema
0.3
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.4
444
Dielectric
Sai
0.65
Resonator
0.25
INPUT

# IPA19 - Flower
run_input_sample "IPA19 sample 1" "IPA19/IPA19.cs" $'213' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
ephemerals
INPUT
run_input_sample "IPA19 no-match" "IPA19/IPA19.cs" $'There is no flower with given type.' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
unknown
INPUT

# IPA20 - Engine
run_input_sample "IPA20 sample" "IPA20/IPA20.cs" $'27500\n1000\n1001' <<'INPUT'
1001
Maruti
Diesel
20000
1002
Kia
Pertro
17000
1003
Hyundai
Diesel
24000
1000
Maruti
Petrol
27500
Petrol
Maruti
INPUT

# IPA21 - Fruits
run_input_sample "IPA21 sample" "IPA21/IPA21.cs" $'888' <<'INPUT'
555
Apple
200
5
777
Orange
150
4
333
Banana
100
4
888
Avocado
250
4
3
INPUT

# IPA22 - Associates
run_input_sample "IPA22 sample" "IPA22/IPA22.cs" $'101\n104' <<'INPUT'
101
Alex
Java
15
102
Albert
Unix
20
103
Alferd
Testing
13
104
Alfa
Java
15
105
Almas
Java
29
Java
INPUT

# IPA23 - Institution
run_input_sample "IPA23 sample" "IPA23/IPA23.cs" $'22000\nKarunya::A' <<'INPUT'
111
Amrita
5000
10000
Chennai
222
Karunya
16000
20000
Coimbatore
333
AppleTech
10000
12000
Chennai
444
Aruna
6000
10000
Vellore
Chennai
Karunya
INPUT

# IPA24 - Inventory
run_input_sample "IPA24 sample" "IPA24/IPA24.cs" $'2 Non-Critical Filling\n3 Non-Critical Filling\n4 Non-Critical Filling' <<'INPUT'
1
100
50
50
2
200
60
40
3
150
35
45
4
80
45
40
45
INPUT

# IPA25 - Cinema
run_input_sample "IPA25 sample" "IPA25/IPA25.cs" $'200\n1401' <<'INPUT'
1101
GVM
4
100
1201
Shankar
5
500
1301
Shankar
3
50
1401
GVM
5
300
GVM
5
300
INPUT

# IPA26 - Player runs
run_input_sample "IPA26 sample" "IPA26/IPA26.cs" $'Grade A\nGrade A\nGrade B' <<'INPUT'
100
Sachin
5
150
13000
101
Sehwag
4
120
10000
103
Dhoni
7
110
7000
104
Kohli
15
57
4400
100
INPUT

# IPA27 - SIM match and sort
run_input_sample "IPA27 sample" "IPA27/IPA27.cs" $'4\n3\n1\n2' <<'INPUT'
1
jio
430
1.32
mumbai
2
idea
320
2.26
mumbai
3
airtel
500
2.54
mumbai
4
vodafone
640
3.21
mumbai
mumbai
3.4
INPUT

# IPA28 - Team
run_input_sample "IPA28 sample" "IPA28/IPA28.cs" $'2\nDoremon\nChina\n40' <<'INPUT'
3
1
Arijit
India
43
2
Doremon
China
40
3
Donal
England
32
35
China
INPUT

# IPA29 - Interest calculation (no source sample; deterministic regression case)
run_input_sample "IPA29 calculated interest" "IPA29/Calculate_Interest.cs" $'5.100' <<'INPUT'
1
10000
5
2
INPUT

# IPA30 - Documents with odd pages
run_input_sample "IPA30 sample" "IPA30/DocsWithOddPagesByAssId.cs" $'2 question1 exams 55\n3 question2 exams 45' <<'INPUT'
1
resume
personal
50
2
question1
exams
55
3
question2
exams
45
4
India
misc
40
INPUT

# IPA31 - Music
run_input_sample "IPA31 sample 1" "IPA31/Music_IPA.cs" $'25\nChildhood Jams\nDance Party\nChill' <<'INPUT'
111
WorkOut
10
15.2
321
Dance Party
20
55.500
721
Childhood Jams
6
50.60
521
Chill
30
78.89
15
20
INPUT
run_input_sample "IPA31 no-match" "IPA31/Music_IPA.cs" $'No playlist found.\nNo playlist found with mentioned attribute.' <<'INPUT'
111
Oldies but Goodies
17
55
321
Guilty Pleasures
27
27
721
night drive
21
345
521
Rainy day
34
21
50
5000
INPUT

# IPA32 - Travel agencies
run_input_sample "IPA32 sample" "IPA32/MyClass.cs" $'50000\nCox and Kings:40000' <<'INPUT'
123
A2Z Agency
Platinum
50000
true
345
SSS Agency
Gold
30000
false
987
Cox and Kings
Diamond
40000
true
888
Global Tours
Silver
20000
false
987
Diamond
INPUT

# IPA33 - Newspaper
run_input_sample "IPA33 sample 1" "IPA33/NewspaperIPA.cs" $'163\nregNo-219\nname-Times of India\npublicationYear-1988\nprice-15' <<'INPUT'
134
Evening Mail
2018
79
178
Morning Mail
2017
65
176
Daily News
2017
98
219
Times of India
1988
15
2017
Times of India
INPUT
run_input_sample "IPA33 no-match" "IPA33/NewspaperIPA.cs" $'No Newspaper found with the mentioned attribute\nNo Newspaper found with the given name' <<'INPUT'
201
Afternoon Mail
2019
79
202
Morning Mail
2014
65
156
Daily News
2004
98
278
Times of India
1967
15
2017
Times of America
INPUT

# IPA34 - Player details
run_input_sample "IPA34 sample 1" "IPA34/PlayerDetails.cs" $'3:Arijit\n1:Arnab\n5:Priyanka' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
India
80
INPUT
run_input_sample "IPA34 no-match" "IPA34/PlayerDetails.cs" $'No player found' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
UK
80
INPUT

# IPA35 - Remove and renumber cars (question requirement: remove ID 1003, then reassign continuous IDs)
run_input_sample "IPA35 remove-middle-and-renumber" "IPA35/RemoveCar.cs" $'1001 : Maruti\n1002 : Kia\n1003 : Taxi\n1004 : Truck' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
1003
INPUT

# IPA36 - Mobile
run_input_sample "IPA36 sample" "IPA36/Mobile.cs" $'65000\nSamsung : 25000\nRealme : 25000' <<'INPUT'
101
25000
Samsung
True
102
19000
Redmi
False
103
28000
Nokia
True
104
25000
Realme
False
105
40000
Samsung
True
Samsung
INPUT

# IPA37 - Song
run_input_sample "IPA37 sample 1" "IPA37/IPA37.cs" $'8.0\n250\nCry Me\n2150\nIn time\n1200\nMirrors' <<'INPUT'
2150
In time
Justin Timberlake
4
250
Cry Me
Justin Timberlake
3
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
celion dion
5
500
Ashes
celion dion
3
celion dion
Justin Timberlake
INPUT
run_input_sample "IPA37 no-match" "IPA37/IPA37.cs" $'There are no songs with given artist\nThere are no songs with given artist' <<'INPUT'
2150
Cry Me
Justin Timberlake
3
1000
Why Not
Enrique Iglesius
5
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
Celion Dion
5
500
Ashes
Celion Dion
3
Bryan Adams
Michael Larkson
INPUT

# IPA38 - Headsets
run_input_sample "IPA38 sample 1" "IPA38/IPA38.cs" $'1769\nBuds 2 Neo\n500' <<'INPUT'
boAt BassHeads
boAt
1220
true
Over Ear Wired
boAt
549
true
In Ear with Mic
JBL
450
true
Buds 2 Neo
RealMe
500
true
boAt
INPUT
run_input_sample "IPA38 no-match" "IPA38/IPA38.cs" $'2769\nNo Headsets available' <<'INPUT'
boAt BassHeads
boAt
1220
false
Over Ear Wired
boAt
1549
false
In Ear with Mic
JBL
450
false
Buds 2 Neo
RealMe
500
false
boAt
INPUT

# IPA39 - Vegetables
run_input_sample "IPA39 sample 1" "IPA39/IPA39.cs" $'1002' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
2
INPUT
run_input_sample "IPA39 no-match" "IPA39/IPA39.cs" $'No such Vegetables' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
7
INPUT

# IPA40 - Cars
run_input_sample "IPA40 sample" "IPA40/IPA40.cs" $'Mercedes\nS-Class\n1250000.0\n2020\n2022\n800000.0' <<'INPUT'
Mercedes
S-Class
2020
1250000
BMW
5-Series
2019
900000
Audi
A4
2022
800000
Jaguar
F-PACE
2021
1100000
Audi
A4
INPUT

# IPA41 - Bank accounts
run_input_sample "IPA41 sample" "IPA41/IPA41.cs" $'5000.0\n15000.0' <<'INPUT'
1001
Alice
5000.0
1002
Bob
10000.0
1003
Charlie
15000.0
1002
5000.0
1001
10000.0
INPUT

# IPA42 - Inheritance
run_input_sample "IPA42 sample" "IPA42/IPA42.cs" $'Roll2\nCourse2\n3.9\nID2\nDepartment2\n100000.0' <<'INPUT'
First1
Last1
20
M
Roll1
Course1
2
3.8
First2
Last2
21
F
Roll2
Course2
3
3.9
Faculty1
Last3
35
M
ID1
Department1
Associate Professor
90000.0
Faculty2
Last4
40
F
ID2
Department2
Professor
100000.0
INPUT

# IPA43 - GPA
run_input_sample "IPA43 sample" "IPA43/IPA43.cs" $'3.6\nJohn\n1234\n3.5\nBob\n9101\n3.9' <<'INPUT'
John
1234
20
M
CSE
2
3.5
Alice
5678
19
F
EEE
1
3.7
Bob
9101
21
M
CSE
4
3.9
Sarah
2345
20
F
ME
3
3.2
CSE
INPUT

# IPA44 - Rectangle
run_input_sample "IPA44 sample" "IPA44/IPA44.cs" $'17.6\n17.4\n31.5\n23.0' <<'INPUT'
5.5
3.2
7.0
4.5
INPUT

# IPA45 - Salary and tax
run_input_sample "IPA45 sample" "IPA45/Solution.cs" $'Yearly salary of John: 660000.0\nTax to be paid by John: 183000.0' <<'INPUT'
John
30
55000.0
INPUT

# IPA46 - Players
run_input_sample "IPA46 sample" "IPA46/Answer.cs" $'1\n2' <<'INPUT'
1
India
Batting
2500000
2
Australia
Batting
1000000
3
Srilanka
Bowling
1700000
4
England
Bowling
2000000
Batting
INPUT

# IPA48 - Valid scores
run_input_sample "IPA48 sample 1" "IPA48/IPA48.cs" $'Valid Scores = [10, 20, 90]' <<'INPUT'
5
10
20
101
90
0
INPUT
run_input_sample "IPA48 no-valid-scores" "IPA48/IPA48.cs" $'No valid score found.' <<'INPUT'
8
-100
101
0
.80
101
120
-75
0.78
INPUT

# IPA49 - Bills
run_input_sample "IPA49 sample" "IPA49/Answer.cs" $'222#Rekha Kumar\n3' <<'INPUT'
4
111
Aman Mittal
Prepaid
914.25
true
222
Rekha Kumar
Prepaid
1425.75
false
333
Samyra Gupta
Prepaid
1305.00
true
444
Mohit Saxena
Postpaid
1300.50
false
false
Prepaid
INPUT

# IPA50 - Transfer funds (timestamp is dynamic; validate stable transaction fields)
cat > /tmp/ipa50-input.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
2000.0
T0001
INPUT
run_contains "IPA50 transfer success" "IPA50/Answer.cs" "/tmp/ipa50-input.txt" \
  "Before Transfer:" \
  "Account 1: John - 12345 - 5000.0" \
  "Account 2: Jane - 67890 - 10000.0" \
  "After Transfer:" \
  "Account 1: John - 12345 - 3000.0" \
  "Account 2: Jane - 67890 - 12000.0" \
  "Transaction Code: T0001" \
  "Amount Transferred: 2000.0" \
  "Timestamp: "
cat > /tmp/ipa50-insufficient.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
6000.0
T0002
INPUT
run_contains "IPA50 insufficient balance" "IPA50/Answer.cs" "/tmp/ipa50-insufficient.txt" \
  "Insufficient Balance in Account 1"

# IPA51 - Beach
run_input_sample "IPA51 sample" "IPA51/Answer.cs" $'4' <<'INPUT'
1001
Puri
3
8600
1002
Digha
5
6200
1003
Digha
3
4000
1004
Digha
4
5500
digha
5000
INPUT

# IPA52 - Employee department and second salary
run_input_sample "IPA52 sample" "IPA52/Solution.cs" $'Computer, Mechanical\n35000' <<'INPUT'
101
Arijit
Computer
4
35000
102
Rakesh
Electronics
2
18000
103
Mahima
Mechanical
3
35000
104
Saniya
Mechanical
5
68000
105
Rajesh
Computer
1
30000
35000
Mechanical
INPUT

# IPA53 - Course status
run_input_sample "IPA53 sample 1" "IPA53/Solution.cs" $'Medium' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
Python
INPUT
run_input_sample "IPA53 no-match" "IPA53/Solution.cs" $'No course found' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
PHP
INPUT

# IPA54 - Course count
run_input_sample "IPA54 sample 1" "IPA54/Solution.cs" $'1' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
3
Online
INPUT
run_input_sample "IPA54 no-match" "IPA54/Solution.cs" $'No course found' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
5
Offline
INPUT

# IPA55 - Resort average price
run_input_sample "IPA55 sample" "IPA55/Solution.cs" $'The average price of 3 star:5817' <<'INPUT'
1004
ABC
3 star
5400.00
4.5
1001
DEF
5 star
4781.45
4.0
1002
GHI
3 star
6235.72
4.2
1008
JKL
2 star
7454.00
4.2
3 star
INPUT


# Additional edge-case checks
run_input_sample "IPA02 single matching brand" "IPA02/footwearProgram.cs" $'3\nBrand not available' <<'INPUT'
100
BrandX
TypeA
1000
101
BrandY
TypeB
900
102
BrandX
TypeA
800
103
BrandZ
TypeA
700
104
BrandQ
TypeC
600
TypeA
BrandQ
INPUT

run_input_sample "IPA03 only one non-day-scholar" "IPA03/IPA3.cs" $'3\nThere are no student from non day scholar' <<'INPUT'
1001
A
IT
90
true
1002
B
IT
70
false
1003
C
ECE
85
true
1004
D
EEE
90
true
INPUT

run_input_sample "IPA18 sort all matching antennas" "IPA18/IPA18.cs" $'333\nTeju\nHema\nSai\nKavya' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
1.0
INPUT

run_input_sample "IPA35 requested car ID absent" "IPA35/RemoveCar.cs" $'There are no car with given id' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
9999
INPUT

# IPA01 - additional focused edge cases for the rewritten C# solution
run_input_sample "IPA01 case-insensitive admin, integer average, stable ties and strict limit" "IPA01/courseProgram.cs" '11
Course C
Course A
Course B' <<'INPUT'
1
Course A
Nisha
10
5
2
Course B
nisha
11
5
3
Course C
Other
13
4
4
Course D
NISHA
13
6
nisha
6
INPUT

run_input_sample "IPA01 admin found but no hands-on score below limit" "IPA01/courseProgram.cs" '15
No Course found with mentioned attributes.' <<'INPUT'
1
Course A
Admin
10
4
2
Course B
Admin
20
5
3
Course C
Other
30
6
4
Course D
Other
40
7
ADMIN
4
INPUT

# IPA02 - focused edge cases for the rewritten C# solution
run_input_sample "IPA02 type missing but brand has multiple records" "IPA02/footwearProgram.cs" 'Footwear not available
3
BrandA
200' <<'INPUT'
1
BrandA
Sandals
100
2
BrandA
Boots
300
3
BrandA
Sneakers
200
4
BrandB
Boots
500
5
BrandC
Boots
700
Formal
branda
INPUT

run_input_sample "IPA02 equal prices retain input order" "IPA02/footwearProgram.cs" '3
2
BrandX
500' <<'INPUT'
1
BrandX
Casual
500
2
BrandX
Casual
500
3
BrandX
Formal
400
4
BrandY
Casual
300
5
BrandZ
Formal
200
CASUAL
brandx
INPUT

# IPA03 - focused edge cases for the rewritten C# solution
run_input_sample "IPA03 no day-scholars but enough non-day-scholars" "IPA03/IPA3.cs" 'There are no such dayscholar students
1002#B#85.0' <<'INPUT'
1001
A
CSE
95
false
1002
B
IT
85
false
1003
C
ECE
70
false
1004
D
EEE
60
false
INPUT

run_input_sample "IPA03 score threshold is strictly greater than 80" "IPA03/IPA3.cs" '1
1004#D#70.0' <<'INPUT'
1001
A
IT
80
true
1002
B
IT
81
true
1003
C
ECE
90
false
1004
D
EEE
70
false
INPUT

run_input_sample "IPA03 all students are day-scholars" "IPA03/IPA3.cs" '3
There are no student from non day scholar' <<'INPUT'
1001
A
IT
81
true
1002
B
IT
85
true
1003
C
ECE
80
true
1004
D
EEE
90
true
INPUT

# IPA04 - focused edge cases for the rewritten C# solution
run_input_sample "IPA04 maximum-pincode tie and case-insensitive address" "IPA04/IPA4.cs" 'id-10
name-Alpha
contactNo-111
address-CityA
pincode-600
id-12
name-Gamma
contactNo-333
address-CityC
pincode-500' <<'INPUT'
3
10
Alpha
111
CityA
600
11
Beta
222
CityB
600
12
Gamma
333
CityC
500
cityc
INPUT

run_input_sample "IPA04 empty college array" "IPA04/IPA4.cs" 'No college found with mentioned attribute
No college found with mentioned attribute' <<'INPUT'
0
Nowhere
INPUT

run_input_sample "IPA04 address miss does not affect maximum-pincode result" "IPA04/IPA4.cs" 'id-2
name-Beta
contactNo-222
address-Y
pincode-200
No college found with mentioned attribute' <<'INPUT'
2
1
Alpha
111
X
100
2
Beta
222
Y
200
Missing
INPUT

echo "========================================"
echo "IPA sample regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
  exit 1
fi
300\\nYashwin%Inspirer' <<'INPUT'
111
Rojer
100
100
Passenger
222
Kalam
200
100
Goods
333
Yashwin
400
300
Army
444
Thanishwini
500
500
Welfare
75
Army
INPUT

run_input_sample "IPA16 classification boundaries and case-insensitive purpose" "IPA16/IPA16.cs" 
run_input_sample "IPA15 sample" "IPA15/IPA15.cs" $'The given Brand is not available\n222' <<'INPUT'
111
iOS
Apple
30000
222
android
Samsung
50000
333
Symbian
HTC
12000
444
Paranoid
HTC
89000
Blackberry
aNdRoid
INPUT

# IPA15 additional regression cases
run_input_sample "IPA15 case-insensitive brand sum and exact OS price threshold" "IPA15/IPA15.cs" $'37000\n300' <<'INPUT'
100
Android
Acme
12000
200
iOS
acme
25000
300
Symbian
Other
50000
400
Paranoid
Other
70000
ACME
sYmBiAn
INPUT

run_input_sample "IPA15 no matching brand and OS price below threshold" "IPA15/IPA15.cs" $'The given Brand is not available\nNo phones are available with specified os and price range' <<'INPUT'
101
Android
Samsung
49999
102
iOS
Apple
30000
103
Symbian
Nokia
20000
104
Paranoid
HTC
60000
Blackberry
ANDROID
INPUT

run_input_sample "IPA15 matching brand sum but OS price below threshold" "IPA15/IPA15.cs" $'50000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
HTC
30000
222
iOS
HTC
20000
333
Symbian
Apple
49999
444
Paranoid
Samsung
89000
htc
SYMBIAN
INPUT

run_input_sample "IPA15 matching OS above threshold and brand total" "IPA15/IPA15.cs" $'30000\n444' <<'INPUT'
111
Android
Apple
10000
222
iOS
Apple
20000
333
Symbian
Samsung
49999
444
Paranoid
HTC
50001
APPLE
paranoid
INPUT

run_input_sample "IPA15 no matching OS but matching brand" "IPA15/IPA15.cs" $'70000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
Samsung
30000
222
iOS
Samsung
40000
333
Symbian
Apple
50000
444
Paranoid
HTC
60000
sAmSuNg
Windows
INPUT

# IPA16 - Naval vessel
run_input_sample "IPA16 sample" "IPA16/IPA16.cs" $'300\nYashwin%Inspirer' <<'INPUT'
111
Rojer
100
100
Passenger
222
Kalam
200
100
Goods
333
Yashwin
400
300
Army
444
Thanishwini
500
500
Welfare
75
Army
INPUT

# IPA17 - Student by grade and month
run_input_sample "IPA17 sample 1" "IPA17/IPA17.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT
run_input_sample "IPA17 no-match" "IPA17/IPA17.cs" $'No student found' <<'INPUT'
111
Sohel
Math
B
22/09/2022
101
Priyanka
English
A
30/03/2022
107
Gopa
History
C
12/05/2022
105
Kamal
Physics
A
27/03/2022
A
7
INPUT
run_input_sample "IPA17 alternate sample" "IPA17/IPA17_AnotherSolution.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT

# IPA18 - Antenna
run_input_sample "IPA18 sample 1" "IPA18/IPA18.cs" $'333\nTeju\nHema' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
0.5
INPUT
run_input_sample "IPA18 no-match" "IPA18/IPA18.cs" $'There is no antenna with given parameter\nNo Antenna found' <<'INPUT'
111
Reconfigurable
Hema
0.3
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.4
444
Dielectric
Sai
0.65
Resonator
0.25
INPUT

# IPA19 - Flower
run_input_sample "IPA19 sample 1" "IPA19/IPA19.cs" $'213' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
ephemerals
INPUT
run_input_sample "IPA19 no-match" "IPA19/IPA19.cs" $'There is no flower with given type.' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
unknown
INPUT

# IPA20 - Engine
run_input_sample "IPA20 sample" "IPA20/IPA20.cs" $'27500\n1000\n1001' <<'INPUT'
1001
Maruti
Diesel
20000
1002
Kia
Pertro
17000
1003
Hyundai
Diesel
24000
1000
Maruti
Petrol
27500
Petrol
Maruti
INPUT

# IPA21 - Fruits
run_input_sample "IPA21 sample" "IPA21/IPA21.cs" $'888' <<'INPUT'
555
Apple
200
5
777
Orange
150
4
333
Banana
100
4
888
Avocado
250
4
3
INPUT

# IPA22 - Associates
run_input_sample "IPA22 sample" "IPA22/IPA22.cs" $'101\n104' <<'INPUT'
101
Alex
Java
15
102
Albert
Unix
20
103
Alferd
Testing
13
104
Alfa
Java
15
105
Almas
Java
29
Java
INPUT

# IPA23 - Institution
run_input_sample "IPA23 sample" "IPA23/IPA23.cs" $'22000\nKarunya::A' <<'INPUT'
111
Amrita
5000
10000
Chennai
222
Karunya
16000
20000
Coimbatore
333
AppleTech
10000
12000
Chennai
444
Aruna
6000
10000
Vellore
Chennai
Karunya
INPUT

# IPA24 - Inventory
run_input_sample "IPA24 sample" "IPA24/IPA24.cs" $'2 Non-Critical Filling\n3 Non-Critical Filling\n4 Non-Critical Filling' <<'INPUT'
1
100
50
50
2
200
60
40
3
150
35
45
4
80
45
40
45
INPUT

# IPA25 - Cinema
run_input_sample "IPA25 sample" "IPA25/IPA25.cs" $'200\n1401' <<'INPUT'
1101
GVM
4
100
1201
Shankar
5
500
1301
Shankar
3
50
1401
GVM
5
300
GVM
5
300
INPUT

# IPA26 - Player runs
run_input_sample "IPA26 sample" "IPA26/IPA26.cs" $'Grade A\nGrade A\nGrade B' <<'INPUT'
100
Sachin
5
150
13000
101
Sehwag
4
120
10000
103
Dhoni
7
110
7000
104
Kohli
15
57
4400
100
INPUT

# IPA27 - SIM match and sort
run_input_sample "IPA27 sample" "IPA27/IPA27.cs" $'4\n3\n1\n2' <<'INPUT'
1
jio
430
1.32
mumbai
2
idea
320
2.26
mumbai
3
airtel
500
2.54
mumbai
4
vodafone
640
3.21
mumbai
mumbai
3.4
INPUT

# IPA28 - Team
run_input_sample "IPA28 sample" "IPA28/IPA28.cs" $'2\nDoremon\nChina\n40' <<'INPUT'
3
1
Arijit
India
43
2
Doremon
China
40
3
Donal
England
32
35
China
INPUT

# IPA29 - Interest calculation (no source sample; deterministic regression case)
run_input_sample "IPA29 calculated interest" "IPA29/Calculate_Interest.cs" $'5.100' <<'INPUT'
1
10000
5
2
INPUT

# IPA30 - Documents with odd pages
run_input_sample "IPA30 sample" "IPA30/DocsWithOddPagesByAssId.cs" $'2 question1 exams 55\n3 question2 exams 45' <<'INPUT'
1
resume
personal
50
2
question1
exams
55
3
question2
exams
45
4
India
misc
40
INPUT

# IPA31 - Music
run_input_sample "IPA31 sample 1" "IPA31/Music_IPA.cs" $'25\nChildhood Jams\nDance Party\nChill' <<'INPUT'
111
WorkOut
10
15.2
321
Dance Party
20
55.500
721
Childhood Jams
6
50.60
521
Chill
30
78.89
15
20
INPUT
run_input_sample "IPA31 no-match" "IPA31/Music_IPA.cs" $'No playlist found.\nNo playlist found with mentioned attribute.' <<'INPUT'
111
Oldies but Goodies
17
55
321
Guilty Pleasures
27
27
721
night drive
21
345
521
Rainy day
34
21
50
5000
INPUT

# IPA32 - Travel agencies
run_input_sample "IPA32 sample" "IPA32/MyClass.cs" $'50000\nCox and Kings:40000' <<'INPUT'
123
A2Z Agency
Platinum
50000
true
345
SSS Agency
Gold
30000
false
987
Cox and Kings
Diamond
40000
true
888
Global Tours
Silver
20000
false
987
Diamond
INPUT

# IPA33 - Newspaper
run_input_sample "IPA33 sample 1" "IPA33/NewspaperIPA.cs" $'163\nregNo-219\nname-Times of India\npublicationYear-1988\nprice-15' <<'INPUT'
134
Evening Mail
2018
79
178
Morning Mail
2017
65
176
Daily News
2017
98
219
Times of India
1988
15
2017
Times of India
INPUT
run_input_sample "IPA33 no-match" "IPA33/NewspaperIPA.cs" $'No Newspaper found with the mentioned attribute\nNo Newspaper found with the given name' <<'INPUT'
201
Afternoon Mail
2019
79
202
Morning Mail
2014
65
156
Daily News
2004
98
278
Times of India
1967
15
2017
Times of America
INPUT

# IPA34 - Player details
run_input_sample "IPA34 sample 1" "IPA34/PlayerDetails.cs" $'3:Arijit\n1:Arnab\n5:Priyanka' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
India
80
INPUT
run_input_sample "IPA34 no-match" "IPA34/PlayerDetails.cs" $'No player found' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
UK
80
INPUT

# IPA35 - Remove and renumber cars (question requirement: remove ID 1003, then reassign continuous IDs)
run_input_sample "IPA35 remove-middle-and-renumber" "IPA35/RemoveCar.cs" $'1001 : Maruti\n1002 : Kia\n1003 : Taxi\n1004 : Truck' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
1003
INPUT

# IPA36 - Mobile
run_input_sample "IPA36 sample" "IPA36/Mobile.cs" $'65000\nSamsung : 25000\nRealme : 25000' <<'INPUT'
101
25000
Samsung
True
102
19000
Redmi
False
103
28000
Nokia
True
104
25000
Realme
False
105
40000
Samsung
True
Samsung
INPUT

# IPA37 - Song
run_input_sample "IPA37 sample 1" "IPA37/IPA37.cs" $'8.0\n250\nCry Me\n2150\nIn time\n1200\nMirrors' <<'INPUT'
2150
In time
Justin Timberlake
4
250
Cry Me
Justin Timberlake
3
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
celion dion
5
500
Ashes
celion dion
3
celion dion
Justin Timberlake
INPUT
run_input_sample "IPA37 no-match" "IPA37/IPA37.cs" $'There are no songs with given artist\nThere are no songs with given artist' <<'INPUT'
2150
Cry Me
Justin Timberlake
3
1000
Why Not
Enrique Iglesius
5
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
Celion Dion
5
500
Ashes
Celion Dion
3
Bryan Adams
Michael Larkson
INPUT

# IPA38 - Headsets
run_input_sample "IPA38 sample 1" "IPA38/IPA38.cs" $'1769\nBuds 2 Neo\n500' <<'INPUT'
boAt BassHeads
boAt
1220
true
Over Ear Wired
boAt
549
true
In Ear with Mic
JBL
450
true
Buds 2 Neo
RealMe
500
true
boAt
INPUT
run_input_sample "IPA38 no-match" "IPA38/IPA38.cs" $'2769\nNo Headsets available' <<'INPUT'
boAt BassHeads
boAt
1220
false
Over Ear Wired
boAt
1549
false
In Ear with Mic
JBL
450
false
Buds 2 Neo
RealMe
500
false
boAt
INPUT

# IPA39 - Vegetables
run_input_sample "IPA39 sample 1" "IPA39/IPA39.cs" $'1002' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
2
INPUT
run_input_sample "IPA39 no-match" "IPA39/IPA39.cs" $'No such Vegetables' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
7
INPUT

# IPA40 - Cars
run_input_sample "IPA40 sample" "IPA40/IPA40.cs" $'Mercedes\nS-Class\n1250000.0\n2020\n2022\n800000.0' <<'INPUT'
Mercedes
S-Class
2020
1250000
BMW
5-Series
2019
900000
Audi
A4
2022
800000
Jaguar
F-PACE
2021
1100000
Audi
A4
INPUT

# IPA41 - Bank accounts
run_input_sample "IPA41 sample" "IPA41/IPA41.cs" $'5000.0\n15000.0' <<'INPUT'
1001
Alice
5000.0
1002
Bob
10000.0
1003
Charlie
15000.0
1002
5000.0
1001
10000.0
INPUT

# IPA42 - Inheritance
run_input_sample "IPA42 sample" "IPA42/IPA42.cs" $'Roll2\nCourse2\n3.9\nID2\nDepartment2\n100000.0' <<'INPUT'
First1
Last1
20
M
Roll1
Course1
2
3.8
First2
Last2
21
F
Roll2
Course2
3
3.9
Faculty1
Last3
35
M
ID1
Department1
Associate Professor
90000.0
Faculty2
Last4
40
F
ID2
Department2
Professor
100000.0
INPUT

# IPA43 - GPA
run_input_sample "IPA43 sample" "IPA43/IPA43.cs" $'3.6\nJohn\n1234\n3.5\nBob\n9101\n3.9' <<'INPUT'
John
1234
20
M
CSE
2
3.5
Alice
5678
19
F
EEE
1
3.7
Bob
9101
21
M
CSE
4
3.9
Sarah
2345
20
F
ME
3
3.2
CSE
INPUT

# IPA44 - Rectangle
run_input_sample "IPA44 sample" "IPA44/IPA44.cs" $'17.6\n17.4\n31.5\n23.0' <<'INPUT'
5.5
3.2
7.0
4.5
INPUT

# IPA45 - Salary and tax
run_input_sample "IPA45 sample" "IPA45/Solution.cs" $'Yearly salary of John: 660000.0\nTax to be paid by John: 183000.0' <<'INPUT'
John
30
55000.0
INPUT

# IPA46 - Players
run_input_sample "IPA46 sample" "IPA46/Answer.cs" $'1\n2' <<'INPUT'
1
India
Batting
2500000
2
Australia
Batting
1000000
3
Srilanka
Bowling
1700000
4
England
Bowling
2000000
Batting
INPUT

# IPA48 - Valid scores
run_input_sample "IPA48 sample 1" "IPA48/IPA48.cs" $'Valid Scores = [10, 20, 90]' <<'INPUT'
5
10
20
101
90
0
INPUT
run_input_sample "IPA48 no-valid-scores" "IPA48/IPA48.cs" $'No valid score found.' <<'INPUT'
8
-100
101
0
.80
101
120
-75
0.78
INPUT

# IPA49 - Bills
run_input_sample "IPA49 sample" "IPA49/Answer.cs" $'222#Rekha Kumar\n3' <<'INPUT'
4
111
Aman Mittal
Prepaid
914.25
true
222
Rekha Kumar
Prepaid
1425.75
false
333
Samyra Gupta
Prepaid
1305.00
true
444
Mohit Saxena
Postpaid
1300.50
false
false
Prepaid
INPUT

# IPA50 - Transfer funds (timestamp is dynamic; validate stable transaction fields)
cat > /tmp/ipa50-input.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
2000.0
T0001
INPUT
run_contains "IPA50 transfer success" "IPA50/Answer.cs" "/tmp/ipa50-input.txt" \
  "Before Transfer:" \
  "Account 1: John - 12345 - 5000.0" \
  "Account 2: Jane - 67890 - 10000.0" \
  "After Transfer:" \
  "Account 1: John - 12345 - 3000.0" \
  "Account 2: Jane - 67890 - 12000.0" \
  "Transaction Code: T0001" \
  "Amount Transferred: 2000.0" \
  "Timestamp: "
cat > /tmp/ipa50-insufficient.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
6000.0
T0002
INPUT
run_contains "IPA50 insufficient balance" "IPA50/Answer.cs" "/tmp/ipa50-insufficient.txt" \
  "Insufficient Balance in Account 1"

# IPA51 - Beach
run_input_sample "IPA51 sample" "IPA51/Answer.cs" $'4' <<'INPUT'
1001
Puri
3
8600
1002
Digha
5
6200
1003
Digha
3
4000
1004
Digha
4
5500
digha
5000
INPUT

# IPA52 - Employee department and second salary
run_input_sample "IPA52 sample" "IPA52/Solution.cs" $'Computer, Mechanical\n35000' <<'INPUT'
101
Arijit
Computer
4
35000
102
Rakesh
Electronics
2
18000
103
Mahima
Mechanical
3
35000
104
Saniya
Mechanical
5
68000
105
Rajesh
Computer
1
30000
35000
Mechanical
INPUT

# IPA53 - Course status
run_input_sample "IPA53 sample 1" "IPA53/Solution.cs" $'Medium' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
Python
INPUT
run_input_sample "IPA53 no-match" "IPA53/Solution.cs" $'No course found' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
PHP
INPUT

# IPA54 - Course count
run_input_sample "IPA54 sample 1" "IPA54/Solution.cs" $'1' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
3
Online
INPUT
run_input_sample "IPA54 no-match" "IPA54/Solution.cs" $'No course found' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
5
Offline
INPUT

# IPA55 - Resort average price
run_input_sample "IPA55 sample" "IPA55/Solution.cs" $'The average price of 3 star:5817' <<'INPUT'
1004
ABC
3 star
5400.00
4.5
1001
DEF
5 star
4781.45
4.0
1002
GHI
3 star
6235.72
4.2
1008
JKL
2 star
7454.00
4.2
3 star
INPUT


# Additional edge-case checks
run_input_sample "IPA02 single matching brand" "IPA02/footwearProgram.cs" $'3\nBrand not available' <<'INPUT'
100
BrandX
TypeA
1000
101
BrandY
TypeB
900
102
BrandX
TypeA
800
103
BrandZ
TypeA
700
104
BrandQ
TypeC
600
TypeA
BrandQ
INPUT

run_input_sample "IPA03 only one non-day-scholar" "IPA03/IPA3.cs" $'3\nThere are no student from non day scholar' <<'INPUT'
1001
A
IT
90
true
1002
B
IT
70
false
1003
C
ECE
85
true
1004
D
EEE
90
true
INPUT

run_input_sample "IPA18 sort all matching antennas" "IPA18/IPA18.cs" $'333\nTeju\nHema\nSai\nKavya' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
1.0
INPUT

run_input_sample "IPA35 requested car ID absent" "IPA35/RemoveCar.cs" $'There are no car with given id' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
9999
INPUT

# IPA01 - additional focused edge cases for the rewritten C# solution
run_input_sample "IPA01 case-insensitive admin, integer average, stable ties and strict limit" "IPA01/courseProgram.cs" '11
Course C
Course A
Course B' <<'INPUT'
1
Course A
Nisha
10
5
2
Course B
nisha
11
5
3
Course C
Other
13
4
4
Course D
NISHA
13
6
nisha
6
INPUT

run_input_sample "IPA01 admin found but no hands-on score below limit" "IPA01/courseProgram.cs" '15
No Course found with mentioned attributes.' <<'INPUT'
1
Course A
Admin
10
4
2
Course B
Admin
20
5
3
Course C
Other
30
6
4
Course D
Other
40
7
ADMIN
4
INPUT

# IPA02 - focused edge cases for the rewritten C# solution
run_input_sample "IPA02 type missing but brand has multiple records" "IPA02/footwearProgram.cs" 'Footwear not available
3
BrandA
200' <<'INPUT'
1
BrandA
Sandals
100
2
BrandA
Boots
300
3
BrandA
Sneakers
200
4
BrandB
Boots
500
5
BrandC
Boots
700
Formal
branda
INPUT

run_input_sample "IPA02 equal prices retain input order" "IPA02/footwearProgram.cs" '3
2
BrandX
500' <<'INPUT'
1
BrandX
Casual
500
2
BrandX
Casual
500
3
BrandX
Formal
400
4
BrandY
Casual
300
5
BrandZ
Formal
200
CASUAL
brandx
INPUT

# IPA03 - focused edge cases for the rewritten C# solution
run_input_sample "IPA03 no day-scholars but enough non-day-scholars" "IPA03/IPA3.cs" 'There are no such dayscholar students
1002#B#85.0' <<'INPUT'
1001
A
CSE
95
false
1002
B
IT
85
false
1003
C
ECE
70
false
1004
D
EEE
60
false
INPUT

run_input_sample "IPA03 score threshold is strictly greater than 80" "IPA03/IPA3.cs" '1
1004#D#70.0' <<'INPUT'
1001
A
IT
80
true
1002
B
IT
81
true
1003
C
ECE
90
false
1004
D
EEE
70
false
INPUT

run_input_sample "IPA03 all students are day-scholars" "IPA03/IPA3.cs" '3
There are no student from non day scholar' <<'INPUT'
1001
A
IT
81
true
1002
B
IT
85
true
1003
C
ECE
80
true
1004
D
EEE
90
true
INPUT

# IPA04 - focused edge cases for the rewritten C# solution
run_input_sample "IPA04 maximum-pincode tie and case-insensitive address" "IPA04/IPA4.cs" 'id-10
name-Alpha
contactNo-111
address-CityA
pincode-600
id-12
name-Gamma
contactNo-333
address-CityC
pincode-500' <<'INPUT'
3
10
Alpha
111
CityA
600
11
Beta
222
CityB
600
12
Gamma
333
CityC
500
cityc
INPUT

run_input_sample "IPA04 empty college array" "IPA04/IPA4.cs" 'No college found with mentioned attribute
No college found with mentioned attribute' <<'INPUT'
0
Nowhere
INPUT

run_input_sample "IPA04 address miss does not affect maximum-pincode result" "IPA04/IPA4.cs" 'id-2
name-Beta
contactNo-222
address-Y
pincode-200
No college found with mentioned attribute' <<'INPUT'
2
1
Alpha
111
X
100
2
Beta
222
Y
200
Missing
INPUT

echo "========================================"
echo "IPA sample regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
  exit 1
fi
93\\nVessel80%Leader' <<'INPUT'
1
Vessel100
100
100
Other
2
Vessel99
100
99
Other
3
Vessel80
100
80
aRmY
4
Vessel55
100
55
Other
80
ARMY
INPUT

run_input_sample "IPA16 no matching purpose prints exact message" "IPA16/IPA16.cs" 
run_input_sample "IPA15 sample" "IPA15/IPA15.cs" $'The given Brand is not available\n222' <<'INPUT'
111
iOS
Apple
30000
222
android
Samsung
50000
333
Symbian
HTC
12000
444
Paranoid
HTC
89000
Blackberry
aNdRoid
INPUT

# IPA15 additional regression cases
run_input_sample "IPA15 case-insensitive brand sum and exact OS price threshold" "IPA15/IPA15.cs" $'37000\n300' <<'INPUT'
100
Android
Acme
12000
200
iOS
acme
25000
300
Symbian
Other
50000
400
Paranoid
Other
70000
ACME
sYmBiAn
INPUT

run_input_sample "IPA15 no matching brand and OS price below threshold" "IPA15/IPA15.cs" $'The given Brand is not available\nNo phones are available with specified os and price range' <<'INPUT'
101
Android
Samsung
49999
102
iOS
Apple
30000
103
Symbian
Nokia
20000
104
Paranoid
HTC
60000
Blackberry
ANDROID
INPUT

run_input_sample "IPA15 matching brand sum but OS price below threshold" "IPA15/IPA15.cs" $'50000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
HTC
30000
222
iOS
HTC
20000
333
Symbian
Apple
49999
444
Paranoid
Samsung
89000
htc
SYMBIAN
INPUT

run_input_sample "IPA15 matching OS above threshold and brand total" "IPA15/IPA15.cs" $'30000\n444' <<'INPUT'
111
Android
Apple
10000
222
iOS
Apple
20000
333
Symbian
Samsung
49999
444
Paranoid
HTC
50001
APPLE
paranoid
INPUT

run_input_sample "IPA15 no matching OS but matching brand" "IPA15/IPA15.cs" $'70000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
Samsung
30000
222
iOS
Samsung
40000
333
Symbian
Apple
50000
444
Paranoid
HTC
60000
sAmSuNg
Windows
INPUT

# IPA16 - Naval vessel
run_input_sample "IPA16 sample" "IPA16/IPA16.cs" $'300\nYashwin%Inspirer' <<'INPUT'
111
Rojer
100
100
Passenger
222
Kalam
200
100
Goods
333
Yashwin
400
300
Army
444
Thanishwini
500
500
Welfare
75
Army
INPUT

# IPA17 - Student by grade and month
run_input_sample "IPA17 sample 1" "IPA17/IPA17.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT
run_input_sample "IPA17 no-match" "IPA17/IPA17.cs" $'No student found' <<'INPUT'
111
Sohel
Math
B
22/09/2022
101
Priyanka
English
A
30/03/2022
107
Gopa
History
C
12/05/2022
105
Kamal
Physics
A
27/03/2022
A
7
INPUT
run_input_sample "IPA17 alternate sample" "IPA17/IPA17_AnotherSolution.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT

# IPA18 - Antenna
run_input_sample "IPA18 sample 1" "IPA18/IPA18.cs" $'333\nTeju\nHema' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
0.5
INPUT
run_input_sample "IPA18 no-match" "IPA18/IPA18.cs" $'There is no antenna with given parameter\nNo Antenna found' <<'INPUT'
111
Reconfigurable
Hema
0.3
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.4
444
Dielectric
Sai
0.65
Resonator
0.25
INPUT

# IPA19 - Flower
run_input_sample "IPA19 sample 1" "IPA19/IPA19.cs" $'213' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
ephemerals
INPUT
run_input_sample "IPA19 no-match" "IPA19/IPA19.cs" $'There is no flower with given type.' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
unknown
INPUT

# IPA20 - Engine
run_input_sample "IPA20 sample" "IPA20/IPA20.cs" $'27500\n1000\n1001' <<'INPUT'
1001
Maruti
Diesel
20000
1002
Kia
Pertro
17000
1003
Hyundai
Diesel
24000
1000
Maruti
Petrol
27500
Petrol
Maruti
INPUT

# IPA21 - Fruits
run_input_sample "IPA21 sample" "IPA21/IPA21.cs" $'888' <<'INPUT'
555
Apple
200
5
777
Orange
150
4
333
Banana
100
4
888
Avocado
250
4
3
INPUT

# IPA22 - Associates
run_input_sample "IPA22 sample" "IPA22/IPA22.cs" $'101\n104' <<'INPUT'
101
Alex
Java
15
102
Albert
Unix
20
103
Alferd
Testing
13
104
Alfa
Java
15
105
Almas
Java
29
Java
INPUT

# IPA23 - Institution
run_input_sample "IPA23 sample" "IPA23/IPA23.cs" $'22000\nKarunya::A' <<'INPUT'
111
Amrita
5000
10000
Chennai
222
Karunya
16000
20000
Coimbatore
333
AppleTech
10000
12000
Chennai
444
Aruna
6000
10000
Vellore
Chennai
Karunya
INPUT

# IPA24 - Inventory
run_input_sample "IPA24 sample" "IPA24/IPA24.cs" $'2 Non-Critical Filling\n3 Non-Critical Filling\n4 Non-Critical Filling' <<'INPUT'
1
100
50
50
2
200
60
40
3
150
35
45
4
80
45
40
45
INPUT

# IPA25 - Cinema
run_input_sample "IPA25 sample" "IPA25/IPA25.cs" $'200\n1401' <<'INPUT'
1101
GVM
4
100
1201
Shankar
5
500
1301
Shankar
3
50
1401
GVM
5
300
GVM
5
300
INPUT

# IPA26 - Player runs
run_input_sample "IPA26 sample" "IPA26/IPA26.cs" $'Grade A\nGrade A\nGrade B' <<'INPUT'
100
Sachin
5
150
13000
101
Sehwag
4
120
10000
103
Dhoni
7
110
7000
104
Kohli
15
57
4400
100
INPUT

# IPA27 - SIM match and sort
run_input_sample "IPA27 sample" "IPA27/IPA27.cs" $'4\n3\n1\n2' <<'INPUT'
1
jio
430
1.32
mumbai
2
idea
320
2.26
mumbai
3
airtel
500
2.54
mumbai
4
vodafone
640
3.21
mumbai
mumbai
3.4
INPUT

# IPA28 - Team
run_input_sample "IPA28 sample" "IPA28/IPA28.cs" $'2\nDoremon\nChina\n40' <<'INPUT'
3
1
Arijit
India
43
2
Doremon
China
40
3
Donal
England
32
35
China
INPUT

# IPA29 - Interest calculation (no source sample; deterministic regression case)
run_input_sample "IPA29 calculated interest" "IPA29/Calculate_Interest.cs" $'5.100' <<'INPUT'
1
10000
5
2
INPUT

# IPA30 - Documents with odd pages
run_input_sample "IPA30 sample" "IPA30/DocsWithOddPagesByAssId.cs" $'2 question1 exams 55\n3 question2 exams 45' <<'INPUT'
1
resume
personal
50
2
question1
exams
55
3
question2
exams
45
4
India
misc
40
INPUT

# IPA31 - Music
run_input_sample "IPA31 sample 1" "IPA31/Music_IPA.cs" $'25\nChildhood Jams\nDance Party\nChill' <<'INPUT'
111
WorkOut
10
15.2
321
Dance Party
20
55.500
721
Childhood Jams
6
50.60
521
Chill
30
78.89
15
20
INPUT
run_input_sample "IPA31 no-match" "IPA31/Music_IPA.cs" $'No playlist found.\nNo playlist found with mentioned attribute.' <<'INPUT'
111
Oldies but Goodies
17
55
321
Guilty Pleasures
27
27
721
night drive
21
345
521
Rainy day
34
21
50
5000
INPUT

# IPA32 - Travel agencies
run_input_sample "IPA32 sample" "IPA32/MyClass.cs" $'50000\nCox and Kings:40000' <<'INPUT'
123
A2Z Agency
Platinum
50000
true
345
SSS Agency
Gold
30000
false
987
Cox and Kings
Diamond
40000
true
888
Global Tours
Silver
20000
false
987
Diamond
INPUT

# IPA33 - Newspaper
run_input_sample "IPA33 sample 1" "IPA33/NewspaperIPA.cs" $'163\nregNo-219\nname-Times of India\npublicationYear-1988\nprice-15' <<'INPUT'
134
Evening Mail
2018
79
178
Morning Mail
2017
65
176
Daily News
2017
98
219
Times of India
1988
15
2017
Times of India
INPUT
run_input_sample "IPA33 no-match" "IPA33/NewspaperIPA.cs" $'No Newspaper found with the mentioned attribute\nNo Newspaper found with the given name' <<'INPUT'
201
Afternoon Mail
2019
79
202
Morning Mail
2014
65
156
Daily News
2004
98
278
Times of India
1967
15
2017
Times of America
INPUT

# IPA34 - Player details
run_input_sample "IPA34 sample 1" "IPA34/PlayerDetails.cs" $'3:Arijit\n1:Arnab\n5:Priyanka' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
India
80
INPUT
run_input_sample "IPA34 no-match" "IPA34/PlayerDetails.cs" $'No player found' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
UK
80
INPUT

# IPA35 - Remove and renumber cars (question requirement: remove ID 1003, then reassign continuous IDs)
run_input_sample "IPA35 remove-middle-and-renumber" "IPA35/RemoveCar.cs" $'1001 : Maruti\n1002 : Kia\n1003 : Taxi\n1004 : Truck' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
1003
INPUT

# IPA36 - Mobile
run_input_sample "IPA36 sample" "IPA36/Mobile.cs" $'65000\nSamsung : 25000\nRealme : 25000' <<'INPUT'
101
25000
Samsung
True
102
19000
Redmi
False
103
28000
Nokia
True
104
25000
Realme
False
105
40000
Samsung
True
Samsung
INPUT

# IPA37 - Song
run_input_sample "IPA37 sample 1" "IPA37/IPA37.cs" $'8.0\n250\nCry Me\n2150\nIn time\n1200\nMirrors' <<'INPUT'
2150
In time
Justin Timberlake
4
250
Cry Me
Justin Timberlake
3
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
celion dion
5
500
Ashes
celion dion
3
celion dion
Justin Timberlake
INPUT
run_input_sample "IPA37 no-match" "IPA37/IPA37.cs" $'There are no songs with given artist\nThere are no songs with given artist' <<'INPUT'
2150
Cry Me
Justin Timberlake
3
1000
Why Not
Enrique Iglesius
5
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
Celion Dion
5
500
Ashes
Celion Dion
3
Bryan Adams
Michael Larkson
INPUT

# IPA38 - Headsets
run_input_sample "IPA38 sample 1" "IPA38/IPA38.cs" $'1769\nBuds 2 Neo\n500' <<'INPUT'
boAt BassHeads
boAt
1220
true
Over Ear Wired
boAt
549
true
In Ear with Mic
JBL
450
true
Buds 2 Neo
RealMe
500
true
boAt
INPUT
run_input_sample "IPA38 no-match" "IPA38/IPA38.cs" $'2769\nNo Headsets available' <<'INPUT'
boAt BassHeads
boAt
1220
false
Over Ear Wired
boAt
1549
false
In Ear with Mic
JBL
450
false
Buds 2 Neo
RealMe
500
false
boAt
INPUT

# IPA39 - Vegetables
run_input_sample "IPA39 sample 1" "IPA39/IPA39.cs" $'1002' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
2
INPUT
run_input_sample "IPA39 no-match" "IPA39/IPA39.cs" $'No such Vegetables' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
7
INPUT

# IPA40 - Cars
run_input_sample "IPA40 sample" "IPA40/IPA40.cs" $'Mercedes\nS-Class\n1250000.0\n2020\n2022\n800000.0' <<'INPUT'
Mercedes
S-Class
2020
1250000
BMW
5-Series
2019
900000
Audi
A4
2022
800000
Jaguar
F-PACE
2021
1100000
Audi
A4
INPUT

# IPA41 - Bank accounts
run_input_sample "IPA41 sample" "IPA41/IPA41.cs" $'5000.0\n15000.0' <<'INPUT'
1001
Alice
5000.0
1002
Bob
10000.0
1003
Charlie
15000.0
1002
5000.0
1001
10000.0
INPUT

# IPA42 - Inheritance
run_input_sample "IPA42 sample" "IPA42/IPA42.cs" $'Roll2\nCourse2\n3.9\nID2\nDepartment2\n100000.0' <<'INPUT'
First1
Last1
20
M
Roll1
Course1
2
3.8
First2
Last2
21
F
Roll2
Course2
3
3.9
Faculty1
Last3
35
M
ID1
Department1
Associate Professor
90000.0
Faculty2
Last4
40
F
ID2
Department2
Professor
100000.0
INPUT

# IPA43 - GPA
run_input_sample "IPA43 sample" "IPA43/IPA43.cs" $'3.6\nJohn\n1234\n3.5\nBob\n9101\n3.9' <<'INPUT'
John
1234
20
M
CSE
2
3.5
Alice
5678
19
F
EEE
1
3.7
Bob
9101
21
M
CSE
4
3.9
Sarah
2345
20
F
ME
3
3.2
CSE
INPUT

# IPA44 - Rectangle
run_input_sample "IPA44 sample" "IPA44/IPA44.cs" $'17.6\n17.4\n31.5\n23.0' <<'INPUT'
5.5
3.2
7.0
4.5
INPUT

# IPA45 - Salary and tax
run_input_sample "IPA45 sample" "IPA45/Solution.cs" $'Yearly salary of John: 660000.0\nTax to be paid by John: 183000.0' <<'INPUT'
John
30
55000.0
INPUT

# IPA46 - Players
run_input_sample "IPA46 sample" "IPA46/Answer.cs" $'1\n2' <<'INPUT'
1
India
Batting
2500000
2
Australia
Batting
1000000
3
Srilanka
Bowling
1700000
4
England
Bowling
2000000
Batting
INPUT

# IPA48 - Valid scores
run_input_sample "IPA48 sample 1" "IPA48/IPA48.cs" $'Valid Scores = [10, 20, 90]' <<'INPUT'
5
10
20
101
90
0
INPUT
run_input_sample "IPA48 no-valid-scores" "IPA48/IPA48.cs" $'No valid score found.' <<'INPUT'
8
-100
101
0
.80
101
120
-75
0.78
INPUT

# IPA49 - Bills
run_input_sample "IPA49 sample" "IPA49/Answer.cs" $'222#Rekha Kumar\n3' <<'INPUT'
4
111
Aman Mittal
Prepaid
914.25
true
222
Rekha Kumar
Prepaid
1425.75
false
333
Samyra Gupta
Prepaid
1305.00
true
444
Mohit Saxena
Postpaid
1300.50
false
false
Prepaid
INPUT

# IPA50 - Transfer funds (timestamp is dynamic; validate stable transaction fields)
cat > /tmp/ipa50-input.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
2000.0
T0001
INPUT
run_contains "IPA50 transfer success" "IPA50/Answer.cs" "/tmp/ipa50-input.txt" \
  "Before Transfer:" \
  "Account 1: John - 12345 - 5000.0" \
  "Account 2: Jane - 67890 - 10000.0" \
  "After Transfer:" \
  "Account 1: John - 12345 - 3000.0" \
  "Account 2: Jane - 67890 - 12000.0" \
  "Transaction Code: T0001" \
  "Amount Transferred: 2000.0" \
  "Timestamp: "
cat > /tmp/ipa50-insufficient.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
6000.0
T0002
INPUT
run_contains "IPA50 insufficient balance" "IPA50/Answer.cs" "/tmp/ipa50-insufficient.txt" \
  "Insufficient Balance in Account 1"

# IPA51 - Beach
run_input_sample "IPA51 sample" "IPA51/Answer.cs" $'4' <<'INPUT'
1001
Puri
3
8600
1002
Digha
5
6200
1003
Digha
3
4000
1004
Digha
4
5500
digha
5000
INPUT

# IPA52 - Employee department and second salary
run_input_sample "IPA52 sample" "IPA52/Solution.cs" $'Computer, Mechanical\n35000' <<'INPUT'
101
Arijit
Computer
4
35000
102
Rakesh
Electronics
2
18000
103
Mahima
Mechanical
3
35000
104
Saniya
Mechanical
5
68000
105
Rajesh
Computer
1
30000
35000
Mechanical
INPUT

# IPA53 - Course status
run_input_sample "IPA53 sample 1" "IPA53/Solution.cs" $'Medium' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
Python
INPUT
run_input_sample "IPA53 no-match" "IPA53/Solution.cs" $'No course found' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
PHP
INPUT

# IPA54 - Course count
run_input_sample "IPA54 sample 1" "IPA54/Solution.cs" $'1' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
3
Online
INPUT
run_input_sample "IPA54 no-match" "IPA54/Solution.cs" $'No course found' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
5
Offline
INPUT

# IPA55 - Resort average price
run_input_sample "IPA55 sample" "IPA55/Solution.cs" $'The average price of 3 star:5817' <<'INPUT'
1004
ABC
3 star
5400.00
4.5
1001
DEF
5 star
4781.45
4.0
1002
GHI
3 star
6235.72
4.2
1008
JKL
2 star
7454.00
4.2
3 star
INPUT


# Additional edge-case checks
run_input_sample "IPA02 single matching brand" "IPA02/footwearProgram.cs" $'3\nBrand not available' <<'INPUT'
100
BrandX
TypeA
1000
101
BrandY
TypeB
900
102
BrandX
TypeA
800
103
BrandZ
TypeA
700
104
BrandQ
TypeC
600
TypeA
BrandQ
INPUT

run_input_sample "IPA03 only one non-day-scholar" "IPA03/IPA3.cs" $'3\nThere are no student from non day scholar' <<'INPUT'
1001
A
IT
90
true
1002
B
IT
70
false
1003
C
ECE
85
true
1004
D
EEE
90
true
INPUT

run_input_sample "IPA18 sort all matching antennas" "IPA18/IPA18.cs" $'333\nTeju\nHema\nSai\nKavya' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
1.0
INPUT

run_input_sample "IPA35 requested car ID absent" "IPA35/RemoveCar.cs" $'There are no car with given id' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
9999
INPUT

# IPA01 - additional focused edge cases for the rewritten C# solution
run_input_sample "IPA01 case-insensitive admin, integer average, stable ties and strict limit" "IPA01/courseProgram.cs" '11
Course C
Course A
Course B' <<'INPUT'
1
Course A
Nisha
10
5
2
Course B
nisha
11
5
3
Course C
Other
13
4
4
Course D
NISHA
13
6
nisha
6
INPUT

run_input_sample "IPA01 admin found but no hands-on score below limit" "IPA01/courseProgram.cs" '15
No Course found with mentioned attributes.' <<'INPUT'
1
Course A
Admin
10
4
2
Course B
Admin
20
5
3
Course C
Other
30
6
4
Course D
Other
40
7
ADMIN
4
INPUT

# IPA02 - focused edge cases for the rewritten C# solution
run_input_sample "IPA02 type missing but brand has multiple records" "IPA02/footwearProgram.cs" 'Footwear not available
3
BrandA
200' <<'INPUT'
1
BrandA
Sandals
100
2
BrandA
Boots
300
3
BrandA
Sneakers
200
4
BrandB
Boots
500
5
BrandC
Boots
700
Formal
branda
INPUT

run_input_sample "IPA02 equal prices retain input order" "IPA02/footwearProgram.cs" '3
2
BrandX
500' <<'INPUT'
1
BrandX
Casual
500
2
BrandX
Casual
500
3
BrandX
Formal
400
4
BrandY
Casual
300
5
BrandZ
Formal
200
CASUAL
brandx
INPUT

# IPA03 - focused edge cases for the rewritten C# solution
run_input_sample "IPA03 no day-scholars but enough non-day-scholars" "IPA03/IPA3.cs" 'There are no such dayscholar students
1002#B#85.0' <<'INPUT'
1001
A
CSE
95
false
1002
B
IT
85
false
1003
C
ECE
70
false
1004
D
EEE
60
false
INPUT

run_input_sample "IPA03 score threshold is strictly greater than 80" "IPA03/IPA3.cs" '1
1004#D#70.0' <<'INPUT'
1001
A
IT
80
true
1002
B
IT
81
true
1003
C
ECE
90
false
1004
D
EEE
70
false
INPUT

run_input_sample "IPA03 all students are day-scholars" "IPA03/IPA3.cs" '3
There are no student from non day scholar' <<'INPUT'
1001
A
IT
81
true
1002
B
IT
85
true
1003
C
ECE
80
true
1004
D
EEE
90
true
INPUT

# IPA04 - focused edge cases for the rewritten C# solution
run_input_sample "IPA04 maximum-pincode tie and case-insensitive address" "IPA04/IPA4.cs" 'id-10
name-Alpha
contactNo-111
address-CityA
pincode-600
id-12
name-Gamma
contactNo-333
address-CityC
pincode-500' <<'INPUT'
3
10
Alpha
111
CityA
600
11
Beta
222
CityB
600
12
Gamma
333
CityC
500
cityc
INPUT

run_input_sample "IPA04 empty college array" "IPA04/IPA4.cs" 'No college found with mentioned attribute
No college found with mentioned attribute' <<'INPUT'
0
Nowhere
INPUT

run_input_sample "IPA04 address miss does not affect maximum-pincode result" "IPA04/IPA4.cs" 'id-2
name-Beta
contactNo-222
address-Y
pincode-200
No college found with mentioned attribute' <<'INPUT'
2
1
Alpha
111
X
100
2
Beta
222
Y
200
Missing
INPUT

echo "========================================"
echo "IPA sample regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
  exit 1
fi
100\\nNo Naval Vessel is available with the specified purpose' <<'INPUT'
1
A
100
100
Passenger
2
B
100
100
Goods
3
C
100
100
Army
4
D
100
100
Welfare
75
Submarine
INPUT

run_input_sample "IPA16 zero planned voyages are safe and no vessel meets threshold" "IPA16/IPA16.cs" 'A%Striver' <<'INPUT'
1
A
0
10
Army
2
B
100
20
Goods
3
C
100
30
Passenger
4
D
100
40
Welfare
101
army
INPUT

# IPA15 - Phone
run_input_sample "IPA15 sample" "IPA15/IPA15.cs" $'The given Brand is not available\n222' <<'INPUT'
111
iOS
Apple
30000
222
android
Samsung
50000
333
Symbian
HTC
12000
444
Paranoid
HTC
89000
Blackberry
aNdRoid
INPUT

# IPA15 additional regression cases
run_input_sample "IPA15 case-insensitive brand sum and exact OS price threshold" "IPA15/IPA15.cs" $'37000\n300' <<'INPUT'
100
Android
Acme
12000
200
iOS
acme
25000
300
Symbian
Other
50000
400
Paranoid
Other
70000
ACME
sYmBiAn
INPUT

run_input_sample "IPA15 no matching brand and OS price below threshold" "IPA15/IPA15.cs" $'The given Brand is not available\nNo phones are available with specified os and price range' <<'INPUT'
101
Android
Samsung
49999
102
iOS
Apple
30000
103
Symbian
Nokia
20000
104
Paranoid
HTC
60000
Blackberry
ANDROID
INPUT

run_input_sample "IPA15 matching brand sum but OS price below threshold" "IPA15/IPA15.cs" $'50000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
HTC
30000
222
iOS
HTC
20000
333
Symbian
Apple
49999
444
Paranoid
Samsung
89000
htc
SYMBIAN
INPUT

run_input_sample "IPA15 matching OS above threshold and brand total" "IPA15/IPA15.cs" $'30000\n444' <<'INPUT'
111
Android
Apple
10000
222
iOS
Apple
20000
333
Symbian
Samsung
49999
444
Paranoid
HTC
50001
APPLE
paranoid
INPUT

run_input_sample "IPA15 no matching OS but matching brand" "IPA15/IPA15.cs" $'70000\nNo phones are available with specified os and price range' <<'INPUT'
111
Android
Samsung
30000
222
iOS
Samsung
40000
333
Symbian
Apple
50000
444
Paranoid
HTC
60000
sAmSuNg
Windows
INPUT

# IPA16 - Naval vessel
run_input_sample "IPA16 sample" "IPA16/IPA16.cs" $'300\nYashwin%Inspirer' <<'INPUT'
111
Rojer
100
100
Passenger
222
Kalam
200
100
Goods
333
Yashwin
400
300
Army
444
Thanishwini
500
500
Welfare
75
Army
INPUT

# IPA17 - Student by grade and month
run_input_sample "IPA17 sample 1" "IPA17/IPA17.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT
run_input_sample "IPA17 no-match" "IPA17/IPA17.cs" $'No student found' <<'INPUT'
111
Sohel
Math
B
22/09/2022
101
Priyanka
English
A
30/03/2022
107
Gopa
History
C
12/05/2022
105
Kamal
Physics
A
27/03/2022
A
7
INPUT
run_input_sample "IPA17 alternate sample" "IPA17/IPA17_AnotherSolution.cs" $'Priyanka\nEnglish\nTatan\nPhysics\n2' <<'INPUT'
111
Arijit
Math
B
22/09/2023
101
Priyanka
English
A
30/03/2022
107
Shreosi
History
C
13/05/2022
105
Tatan
Physics
A
27/03/2022
A
3
INPUT

# IPA18 - Antenna
run_input_sample "IPA18 sample 1" "IPA18/IPA18.cs" $'333\nTeju\nHema' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
0.5
INPUT
run_input_sample "IPA18 no-match" "IPA18/IPA18.cs" $'There is no antenna with given parameter\nNo Antenna found' <<'INPUT'
111
Reconfigurable
Hema
0.3
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.4
444
Dielectric
Sai
0.65
Resonator
0.25
INPUT

# IPA19 - Flower
run_input_sample "IPA19 sample 1" "IPA19/IPA19.cs" $'213' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
ephemerals
INPUT
run_input_sample "IPA19 no-match" "IPA19/IPA19.cs" $'There is no flower with given type.' <<'INPUT'
123
Yellow trout lilly
3000
5
ephemerals
345
snowdrop
2500
4
ephemerals
321
Yarrow
1000
4
perennials
213
red trillium
2250
4
ephemerals
unknown
INPUT

# IPA20 - Engine
run_input_sample "IPA20 sample" "IPA20/IPA20.cs" $'27500\n1000\n1001' <<'INPUT'
1001
Maruti
Diesel
20000
1002
Kia
Pertro
17000
1003
Hyundai
Diesel
24000
1000
Maruti
Petrol
27500
Petrol
Maruti
INPUT

# IPA21 - Fruits
run_input_sample "IPA21 sample" "IPA21/IPA21.cs" $'888' <<'INPUT'
555
Apple
200
5
777
Orange
150
4
333
Banana
100
4
888
Avocado
250
4
3
INPUT

# IPA22 - Associates
run_input_sample "IPA22 sample" "IPA22/IPA22.cs" $'101\n104' <<'INPUT'
101
Alex
Java
15
102
Albert
Unix
20
103
Alferd
Testing
13
104
Alfa
Java
15
105
Almas
Java
29
Java
INPUT

# IPA23 - Institution
run_input_sample "IPA23 sample" "IPA23/IPA23.cs" $'22000\nKarunya::A' <<'INPUT'
111
Amrita
5000
10000
Chennai
222
Karunya
16000
20000
Coimbatore
333
AppleTech
10000
12000
Chennai
444
Aruna
6000
10000
Vellore
Chennai
Karunya
INPUT

# IPA24 - Inventory
run_input_sample "IPA24 sample" "IPA24/IPA24.cs" $'2 Non-Critical Filling\n3 Non-Critical Filling\n4 Non-Critical Filling' <<'INPUT'
1
100
50
50
2
200
60
40
3
150
35
45
4
80
45
40
45
INPUT

# IPA25 - Cinema
run_input_sample "IPA25 sample" "IPA25/IPA25.cs" $'200\n1401' <<'INPUT'
1101
GVM
4
100
1201
Shankar
5
500
1301
Shankar
3
50
1401
GVM
5
300
GVM
5
300
INPUT

# IPA26 - Player runs
run_input_sample "IPA26 sample" "IPA26/IPA26.cs" $'Grade A\nGrade A\nGrade B' <<'INPUT'
100
Sachin
5
150
13000
101
Sehwag
4
120
10000
103
Dhoni
7
110
7000
104
Kohli
15
57
4400
100
INPUT

# IPA27 - SIM match and sort
run_input_sample "IPA27 sample" "IPA27/IPA27.cs" $'4\n3\n1\n2' <<'INPUT'
1
jio
430
1.32
mumbai
2
idea
320
2.26
mumbai
3
airtel
500
2.54
mumbai
4
vodafone
640
3.21
mumbai
mumbai
3.4
INPUT

# IPA28 - Team
run_input_sample "IPA28 sample" "IPA28/IPA28.cs" $'2\nDoremon\nChina\n40' <<'INPUT'
3
1
Arijit
India
43
2
Doremon
China
40
3
Donal
England
32
35
China
INPUT

# IPA29 - Interest calculation (no source sample; deterministic regression case)
run_input_sample "IPA29 calculated interest" "IPA29/Calculate_Interest.cs" $'5.100' <<'INPUT'
1
10000
5
2
INPUT

# IPA30 - Documents with odd pages
run_input_sample "IPA30 sample" "IPA30/DocsWithOddPagesByAssId.cs" $'2 question1 exams 55\n3 question2 exams 45' <<'INPUT'
1
resume
personal
50
2
question1
exams
55
3
question2
exams
45
4
India
misc
40
INPUT

# IPA31 - Music
run_input_sample "IPA31 sample 1" "IPA31/Music_IPA.cs" $'25\nChildhood Jams\nDance Party\nChill' <<'INPUT'
111
WorkOut
10
15.2
321
Dance Party
20
55.500
721
Childhood Jams
6
50.60
521
Chill
30
78.89
15
20
INPUT
run_input_sample "IPA31 no-match" "IPA31/Music_IPA.cs" $'No playlist found.\nNo playlist found with mentioned attribute.' <<'INPUT'
111
Oldies but Goodies
17
55
321
Guilty Pleasures
27
27
721
night drive
21
345
521
Rainy day
34
21
50
5000
INPUT

# IPA32 - Travel agencies
run_input_sample "IPA32 sample" "IPA32/MyClass.cs" $'50000\nCox and Kings:40000' <<'INPUT'
123
A2Z Agency
Platinum
50000
true
345
SSS Agency
Gold
30000
false
987
Cox and Kings
Diamond
40000
true
888
Global Tours
Silver
20000
false
987
Diamond
INPUT

# IPA33 - Newspaper
run_input_sample "IPA33 sample 1" "IPA33/NewspaperIPA.cs" $'163\nregNo-219\nname-Times of India\npublicationYear-1988\nprice-15' <<'INPUT'
134
Evening Mail
2018
79
178
Morning Mail
2017
65
176
Daily News
2017
98
219
Times of India
1988
15
2017
Times of India
INPUT
run_input_sample "IPA33 no-match" "IPA33/NewspaperIPA.cs" $'No Newspaper found with the mentioned attribute\nNo Newspaper found with the given name' <<'INPUT'
201
Afternoon Mail
2019
79
202
Morning Mail
2014
65
156
Daily News
2004
98
278
Times of India
1967
15
2017
Times of America
INPUT

# IPA34 - Player details
run_input_sample "IPA34 sample 1" "IPA34/PlayerDetails.cs" $'3:Arijit\n1:Arnab\n5:Priyanka' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
India
80
INPUT
run_input_sample "IPA34 no-match" "IPA34/PlayerDetails.cs" $'No player found' <<'INPUT'
5
1
Arnab
India
4
94
2
Virat
UK
5
68
3
Arijit
India
82
87
4
Raj
India
21
78
5
Priyanka
India
12
86
UK
80
INPUT

# IPA35 - Remove and renumber cars (question requirement: remove ID 1003, then reassign continuous IDs)
run_input_sample "IPA35 remove-middle-and-renumber" "IPA35/RemoveCar.cs" $'1001 : Maruti\n1002 : Kia\n1003 : Taxi\n1004 : Truck' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
1003
INPUT

# IPA36 - Mobile
run_input_sample "IPA36 sample" "IPA36/Mobile.cs" $'65000\nSamsung : 25000\nRealme : 25000' <<'INPUT'
101
25000
Samsung
True
102
19000
Redmi
False
103
28000
Nokia
True
104
25000
Realme
False
105
40000
Samsung
True
Samsung
INPUT

# IPA37 - Song
run_input_sample "IPA37 sample 1" "IPA37/IPA37.cs" $'8.0\n250\nCry Me\n2150\nIn time\n1200\nMirrors' <<'INPUT'
2150
In time
Justin Timberlake
4
250
Cry Me
Justin Timberlake
3
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
celion dion
5
500
Ashes
celion dion
3
celion dion
Justin Timberlake
INPUT
run_input_sample "IPA37 no-match" "IPA37/IPA37.cs" $'There are no songs with given artist\nThere are no songs with given artist' <<'INPUT'
2150
Cry Me
Justin Timberlake
3
1000
Why Not
Enrique Iglesius
5
1200
Mirrors
Justin Timberlake
5
1300
That's the way it is
Celion Dion
5
500
Ashes
Celion Dion
3
Bryan Adams
Michael Larkson
INPUT

# IPA38 - Headsets
run_input_sample "IPA38 sample 1" "IPA38/IPA38.cs" $'1769\nBuds 2 Neo\n500' <<'INPUT'
boAt BassHeads
boAt
1220
true
Over Ear Wired
boAt
549
true
In Ear with Mic
JBL
450
true
Buds 2 Neo
RealMe
500
true
boAt
INPUT
run_input_sample "IPA38 no-match" "IPA38/IPA38.cs" $'2769\nNo Headsets available' <<'INPUT'
boAt BassHeads
boAt
1220
false
Over Ear Wired
boAt
1549
false
In Ear with Mic
JBL
450
false
Buds 2 Neo
RealMe
500
false
boAt
INPUT

# IPA39 - Vegetables
run_input_sample "IPA39 sample 1" "IPA39/IPA39.cs" $'1002' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
2
INPUT
run_input_sample "IPA39 no-match" "IPA39/IPA39.cs" $'No such Vegetables' <<'INPUT'
1001
Carrot
90
5
1002
Tomato
40
4
1003
Bectroot
80
4
1004
Onion
78
3
7
INPUT

# IPA40 - Cars
run_input_sample "IPA40 sample" "IPA40/IPA40.cs" $'Mercedes\nS-Class\n1250000.0\n2020\n2022\n800000.0' <<'INPUT'
Mercedes
S-Class
2020
1250000
BMW
5-Series
2019
900000
Audi
A4
2022
800000
Jaguar
F-PACE
2021
1100000
Audi
A4
INPUT

# IPA41 - Bank accounts
run_input_sample "IPA41 sample" "IPA41/IPA41.cs" $'5000.0\n15000.0' <<'INPUT'
1001
Alice
5000.0
1002
Bob
10000.0
1003
Charlie
15000.0
1002
5000.0
1001
10000.0
INPUT

# IPA42 - Inheritance
run_input_sample "IPA42 sample" "IPA42/IPA42.cs" $'Roll2\nCourse2\n3.9\nID2\nDepartment2\n100000.0' <<'INPUT'
First1
Last1
20
M
Roll1
Course1
2
3.8
First2
Last2
21
F
Roll2
Course2
3
3.9
Faculty1
Last3
35
M
ID1
Department1
Associate Professor
90000.0
Faculty2
Last4
40
F
ID2
Department2
Professor
100000.0
INPUT

# IPA43 - GPA
run_input_sample "IPA43 sample" "IPA43/IPA43.cs" $'3.6\nJohn\n1234\n3.5\nBob\n9101\n3.9' <<'INPUT'
John
1234
20
M
CSE
2
3.5
Alice
5678
19
F
EEE
1
3.7
Bob
9101
21
M
CSE
4
3.9
Sarah
2345
20
F
ME
3
3.2
CSE
INPUT

# IPA44 - Rectangle
run_input_sample "IPA44 sample" "IPA44/IPA44.cs" $'17.6\n17.4\n31.5\n23.0' <<'INPUT'
5.5
3.2
7.0
4.5
INPUT

# IPA45 - Salary and tax
run_input_sample "IPA45 sample" "IPA45/Solution.cs" $'Yearly salary of John: 660000.0\nTax to be paid by John: 183000.0' <<'INPUT'
John
30
55000.0
INPUT

# IPA46 - Players
run_input_sample "IPA46 sample" "IPA46/Answer.cs" $'1\n2' <<'INPUT'
1
India
Batting
2500000
2
Australia
Batting
1000000
3
Srilanka
Bowling
1700000
4
England
Bowling
2000000
Batting
INPUT

# IPA48 - Valid scores
run_input_sample "IPA48 sample 1" "IPA48/IPA48.cs" $'Valid Scores = [10, 20, 90]' <<'INPUT'
5
10
20
101
90
0
INPUT
run_input_sample "IPA48 no-valid-scores" "IPA48/IPA48.cs" $'No valid score found.' <<'INPUT'
8
-100
101
0
.80
101
120
-75
0.78
INPUT

# IPA49 - Bills
run_input_sample "IPA49 sample" "IPA49/Answer.cs" $'222#Rekha Kumar\n3' <<'INPUT'
4
111
Aman Mittal
Prepaid
914.25
true
222
Rekha Kumar
Prepaid
1425.75
false
333
Samyra Gupta
Prepaid
1305.00
true
444
Mohit Saxena
Postpaid
1300.50
false
false
Prepaid
INPUT

# IPA50 - Transfer funds (timestamp is dynamic; validate stable transaction fields)
cat > /tmp/ipa50-input.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
2000.0
T0001
INPUT
run_contains "IPA50 transfer success" "IPA50/Answer.cs" "/tmp/ipa50-input.txt" \
  "Before Transfer:" \
  "Account 1: John - 12345 - 5000.0" \
  "Account 2: Jane - 67890 - 10000.0" \
  "After Transfer:" \
  "Account 1: John - 12345 - 3000.0" \
  "Account 2: Jane - 67890 - 12000.0" \
  "Transaction Code: T0001" \
  "Amount Transferred: 2000.0" \
  "Timestamp: "
cat > /tmp/ipa50-insufficient.txt <<'INPUT'
12345
John
5000.0
67890
Jane
10000.0
6000.0
T0002
INPUT
run_contains "IPA50 insufficient balance" "IPA50/Answer.cs" "/tmp/ipa50-insufficient.txt" \
  "Insufficient Balance in Account 1"

# IPA51 - Beach
run_input_sample "IPA51 sample" "IPA51/Answer.cs" $'4' <<'INPUT'
1001
Puri
3
8600
1002
Digha
5
6200
1003
Digha
3
4000
1004
Digha
4
5500
digha
5000
INPUT

# IPA52 - Employee department and second salary
run_input_sample "IPA52 sample" "IPA52/Solution.cs" $'Computer, Mechanical\n35000' <<'INPUT'
101
Arijit
Computer
4
35000
102
Rakesh
Electronics
2
18000
103
Mahima
Mechanical
3
35000
104
Saniya
Mechanical
5
68000
105
Rajesh
Computer
1
30000
35000
Mechanical
INPUT

# IPA53 - Course status
run_input_sample "IPA53 sample 1" "IPA53/Solution.cs" $'Medium' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
Python
INPUT
run_input_sample "IPA53 no-match" "IPA53/Solution.cs" $'No course found' <<'INPUT'
Java
1200
Online
False
Python
600
Offline
False
HTML
800
Offline
False
JavaScript
300
Online
True
PHP
INPUT

# IPA54 - Course count
run_input_sample "IPA54 sample 1" "IPA54/Solution.cs" $'1' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
3
Online
INPUT
run_input_sample "IPA54 no-match" "IPA54/Solution.cs" $'No course found' <<'INPUT'
1001
Java
5
Online
True
1002
Python
3
Offline
False
1003
HTML
4
Offline
True
1004
JavaScript
2
Online
False
5
Offline
INPUT

# IPA55 - Resort average price
run_input_sample "IPA55 sample" "IPA55/Solution.cs" $'The average price of 3 star:5817' <<'INPUT'
1004
ABC
3 star
5400.00
4.5
1001
DEF
5 star
4781.45
4.0
1002
GHI
3 star
6235.72
4.2
1008
JKL
2 star
7454.00
4.2
3 star
INPUT


# Additional edge-case checks
run_input_sample "IPA02 single matching brand" "IPA02/footwearProgram.cs" $'3\nBrand not available' <<'INPUT'
100
BrandX
TypeA
1000
101
BrandY
TypeB
900
102
BrandX
TypeA
800
103
BrandZ
TypeA
700
104
BrandQ
TypeC
600
TypeA
BrandQ
INPUT

run_input_sample "IPA03 only one non-day-scholar" "IPA03/IPA3.cs" $'3\nThere are no student from non day scholar' <<'INPUT'
1001
A
IT
90
true
1002
B
IT
70
false
1003
C
ECE
85
true
1004
D
EEE
90
true
INPUT

run_input_sample "IPA18 sort all matching antennas" "IPA18/IPA18.cs" $'333\nTeju\nHema\nSai\nKavya' <<'INPUT'
111
Reconfigurable
Hema
0.4
222
Wearable
Kavya
0.9
333
Microstrip
Teju
0.3
444
Dielectric
Sai
0.65
Microstrip
1.0
INPUT

run_input_sample "IPA35 requested car ID absent" "IPA35/RemoveCar.cs" $'There are no car with given id' <<'INPUT'
1001
Maruti
Diesel
1002
Kia
Petro
1003
Hyundai
Diesel
1004
Taxi
Petrol
1005
Truck
Diesel
9999
INPUT

# IPA01 - additional focused edge cases for the rewritten C# solution
run_input_sample "IPA01 case-insensitive admin, integer average, stable ties and strict limit" "IPA01/courseProgram.cs" '11
Course C
Course A
Course B' <<'INPUT'
1
Course A
Nisha
10
5
2
Course B
nisha
11
5
3
Course C
Other
13
4
4
Course D
NISHA
13
6
nisha
6
INPUT

run_input_sample "IPA01 admin found but no hands-on score below limit" "IPA01/courseProgram.cs" '15
No Course found with mentioned attributes.' <<'INPUT'
1
Course A
Admin
10
4
2
Course B
Admin
20
5
3
Course C
Other
30
6
4
Course D
Other
40
7
ADMIN
4
INPUT

# IPA02 - focused edge cases for the rewritten C# solution
run_input_sample "IPA02 type missing but brand has multiple records" "IPA02/footwearProgram.cs" 'Footwear not available
3
BrandA
200' <<'INPUT'
1
BrandA
Sandals
100
2
BrandA
Boots
300
3
BrandA
Sneakers
200
4
BrandB
Boots
500
5
BrandC
Boots
700
Formal
branda
INPUT

run_input_sample "IPA02 equal prices retain input order" "IPA02/footwearProgram.cs" '3
2
BrandX
500' <<'INPUT'
1
BrandX
Casual
500
2
BrandX
Casual
500
3
BrandX
Formal
400
4
BrandY
Casual
300
5
BrandZ
Formal
200
CASUAL
brandx
INPUT

# IPA03 - focused edge cases for the rewritten C# solution
run_input_sample "IPA03 no day-scholars but enough non-day-scholars" "IPA03/IPA3.cs" 'There are no such dayscholar students
1002#B#85.0' <<'INPUT'
1001
A
CSE
95
false
1002
B
IT
85
false
1003
C
ECE
70
false
1004
D
EEE
60
false
INPUT

run_input_sample "IPA03 score threshold is strictly greater than 80" "IPA03/IPA3.cs" '1
1004#D#70.0' <<'INPUT'
1001
A
IT
80
true
1002
B
IT
81
true
1003
C
ECE
90
false
1004
D
EEE
70
false
INPUT

run_input_sample "IPA03 all students are day-scholars" "IPA03/IPA3.cs" '3
There are no student from non day scholar' <<'INPUT'
1001
A
IT
81
true
1002
B
IT
85
true
1003
C
ECE
80
true
1004
D
EEE
90
true
INPUT

# IPA04 - focused edge cases for the rewritten C# solution
run_input_sample "IPA04 maximum-pincode tie and case-insensitive address" "IPA04/IPA4.cs" 'id-10
name-Alpha
contactNo-111
address-CityA
pincode-600
id-12
name-Gamma
contactNo-333
address-CityC
pincode-500' <<'INPUT'
3
10
Alpha
111
CityA
600
11
Beta
222
CityB
600
12
Gamma
333
CityC
500
cityc
INPUT

run_input_sample "IPA04 empty college array" "IPA04/IPA4.cs" 'No college found with mentioned attribute
No college found with mentioned attribute' <<'INPUT'
0
Nowhere
INPUT

run_input_sample "IPA04 address miss does not affect maximum-pincode result" "IPA04/IPA4.cs" 'id-2
name-Beta
contactNo-222
address-Y
pincode-200
No college found with mentioned attribute' <<'INPUT'
2
1
Alpha
111
X
100
2
Beta
222
Y
200
Missing
INPUT

echo "========================================"
echo "IPA sample regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
  exit 1
fi
