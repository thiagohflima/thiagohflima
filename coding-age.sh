#!/usr/bin/env bash
# Updates the <!--age-->...<!--/age--> marker in README.md with the time
# elapsed since the first line of code (January 2009). Runs monthly in CI;
# stays a no-op in between since the age only changes once per month.
set -euo pipefail

start_y=2009; start_m=1
ny=$(date +%Y); nm=$(date +%-m)
total=$(( (ny - start_y) * 12 + (nm - start_m) ))
years=$(( total / 12 )); months=$(( total % 12 ))
yw="years"; mw="months"
[ "$years" -eq 1 ] && yw="year"
[ "$months" -eq 1 ] && mw="month"
age="$years $yw, $months $mw"
echo "Computed: $age"

# -i.bak + rm: in-place edit that works on both GNU (CI) and BSD (macOS) sed
sed -i.bak -E "s|<!--age-->.*<!--/age-->|<!--age-->${age}<!--/age-->|" README.md
rm README.md.bak
