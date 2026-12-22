#!/bin/bash
while read username; do
  if id "$username" &>/dev/null; then
    echo "User $username already exists"
  else
    sudo useradd -m -s /bin/bash "$username"
    echo "Created user: $username"
  fi
done < users.txt
