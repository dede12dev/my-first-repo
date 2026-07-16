#!/bin/bash

threshold=80
usage=$(df / | tail -1 | awk '{print $5}' | tr -d '%')
echo "DEBUG: usage=[$usage]"

echo "Использование диска: ${usage}%"

if [ "$usage" -gt "$threshold" ]; then
echo "ВНИМАНИЕ: диск заполнен больше чем на ${threshold}%!"
else
echo "Все в порядку, места достаточно"
fi

