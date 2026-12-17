#!/usr/bin/env bash

S=./kaina.sh
PASS=0
FAIL=0

#1 input 0
OUT=$("$S" "0" 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'0' ] && [ $KODAS -eq 0 ]; then
  echo "✅ Skaičius 0: tikėtasi 0, gauta $OUT"
  PASS=$((PASS + 1))
else
  echo "❌ Skaičius 0: tikėtasi 0, gauta $OUT"
  FAIL=$((FAIL + 1))
fi

#2 input 30
OUT=$("$S" "30" 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'0' ] && [ $KODAS -eq 0 ]; then
  echo "✅ Skaičius 30: tikėtasi 0, gauta $OUT"
  PASS=$((PASS + 1))
else
  echo "❌ Skaičius 30: tikėtasi 0, gauta $OUT"
  FAIL=$((FAIL + 1))
fi

#3 input 31
OUT=$("$S" "31" 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'2' ] && [ $KODAS -eq 0 ]; then
  echo "✅ Skaičius 31: tikėtasi 2, gauta $OUT"
  PASS=$((PASS + 1))
else
  echo "❌ Skaičius 31: tikėtasi 2, gauta $OUT"
  FAIL=$((FAIL + 1))
fi

#4 input 120
OUT=$("$S" "120" 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'2' ] && [ $KODAS -eq 0 ]; then
  echo "✅ Skaičius 120: tikėtasi 2, gauta $OUT"
  PASS=$((PASS + 1))
else
  echo "❌ Skaičius 120: tikėtasi 2, gauta $OUT"
  FAIL=$((FAIL + 1))
fi

#5 input 121
OUT=$("$S" "121" 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'5' ] && [ $KODAS -eq 0 ]; then
  echo "✅ Skaičius 121: tikėtasi 5, gauta $OUT"
  PASS=$((PASS + 1))
else
  echo "❌ Skaičius 121: tikėtasi 5, gauta $OUT"
  FAIL=$((FAIL + 1))
fi

#end
echo "Islaikyta $PASS / $((PASS + FAIL))"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
