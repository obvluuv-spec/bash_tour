#! /bin/bash

echo "are u sure to commit, add, push all? y/n: "
read decision
commit_msg=$1

if [[ -z  $commit_msg ]]; then
    echo "Error; no commit message"
    exit 1
fi

if [[ "$decision" == "y" || "$decision" == "Y" ]]; then
    git add . && git commit -m "$commit_msg" && git push

else
    echo "cancelled"
    exit 0
fi
