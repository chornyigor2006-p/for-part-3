#!/bin/bash


FILE="random_numbers.txt"


echo "Генерую 5 випадкових додатних чисел та записую у файл $FILE..."

> "$FILE"

for i in {1..5}; do

    RANDOM_NUM=$((RANDOM % 1000 + 1))
    echo "$RANDOM_NUM" >> "$FILE"
done


echo -e "\n--- Згенеровані числа у файлі $FILE ---"
cat "$FILE"
echo "----------------------------------------"


echo -e "\nЗнаходжу найменше число..."

SMALLEST_NUM=$(sort -n "$FILE" | head -n 1)

echo "Найменше число: $SMALLEST_NUM"


echo "$SMALLEST_NUM" > "$FILE"


echo -e "\n--- Результат: Вміст файлу $FILE після видалення ---"
cat "$FILE"
echo "-----------------------------------------------------"

echo -e "\nСкрипт завершено. Найменше число збережено у файлі."
