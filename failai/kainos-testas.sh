#!/usr/bin/env bash

PASS=0
FAIL=0
KODAS=0



#Tikrinam su argumentu 0
OUT=$(./kaina.sh 0)


if [[ "$OUT" == 0 ]]; then
	echo "✅ 0 Testas pavyko, rezultas: $OUT"
	PASS=$((PASS + 1))
else
	echo "❌Testas nepavyko, reikia 0, rezultatas $OUT"
	FAIL=$((FAIL + 1))
fi

#Tikrinam su argumentu 30
OUT=$(./kaina.sh 30)


if [[ "$OUT" == 0 ]]; then
        echo "✅ 30 Testas pavyko, rezultas: $OUT"
        PASS=$((PASS + 1))
else
        echo "❌Testas nepavyko, reikia 0, rezultatas $OUT"
        FAIL=$((FAIL + 1))
fi

#Tikrinam su argumentu 31
OUT=$(./kaina.sh 31)


if [[ "$OUT" == 2 ]]; then
        echo "✅ 31 Testas pavyko, rezultas: $OUT"
        PASS=$((PASS + 1))
else
        echo "❌Testas nepavyko, reikia 2, rezultatas $OUT"
        FAIL=$((FAIL + 1))
fi

#Tikrinam su argumentu 120
OUT=$(./kaina.sh 120)


if [[ "$OUT" == 2 ]]; then
        echo "✅ 120 Testas pavyko, rezultas: $OUT"
        PASS=$((PASS + 1))
else
        echo "❌Testas nepavyko, reikia 2 rezultatas $OUT"
        FAIL=$((FAIL + 1))
fi

#Tikrinam su argumentu 121
OUT=$(./kaina.sh 121)


if [[ "$OUT" == 5 ]]; then
        echo "✅ 121 Testas pavyko, rezultas: $OUT"
        PASS=$((PASS + 1))
else
        echo "❌Testas nepavyko, reikia 5, rezultatas $OUT"
        FAIL=$((FAIL + 1))
        exit 1
fi

#Tikrinam bu argumentu
OUT=$(./kaina.sh 2>&1)
KODAS=$?

if [[ "$OUT" ==  $'Naudojimas: ./kaina.sh MINUTES'  ]]; then
        echo "✅ Testas pavyko, Kodas: $KODAS Gautas rezultas: $OUT"
        PASS=$((PASS + 1))
else
        echo "❌ Testas nepavyko, rezultatas $OUT"
        FAIL=$((FAIL + 1))
fi

if [[ "$FAIL" -gt 0 ]]; then
	exit 1
else
	exit 0
fi
