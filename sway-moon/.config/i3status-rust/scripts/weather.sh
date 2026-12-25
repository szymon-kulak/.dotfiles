#!/usr/bin/env bash

weather=$(curl -s "wttr.in?format=%t\n")

echo "<span size='medium'>󰔏</span>  ${weather#+}"
