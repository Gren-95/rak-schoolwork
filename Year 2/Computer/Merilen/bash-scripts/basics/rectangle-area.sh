#!/bin/bash

Rectangle_area() {
    area=$(($1 * $2))
    echo "area is : $area"
}

echo "sisesta esimene külg"
read -r nr1
#echo "$nr1"

echo "sisesta teine külg"
read -r nr2
#echo "$nr2"

    Rectangle_area "$nr1" "$nr2"
    # muuda skripti nii, et väärtuseid oleks võimalik kasutajal sisestada.