#!/bin/bash

commit_msg=$1

# Check the commit message first, before asking anything
if [[ -z "$commit_msg" ]]; then
    echo "Error: no commit message"
    echo "Usage: $0 \"your commit message\""
    exit 1
fi



# Stop if there is nothing to commit
if [[ -z "$(git status --porcelain)"  ]]; then
    echo "Nothing to commit"
    exit 0
fi

branch=$(git branch --show-current)
    if [[ "$branch" == "main" ]]; then
        read -r -p "WARNING! You are committing to the 'main' branch! Are you sure? y/n:" dec
        if [[ "$dec" == "y" ]]; then
            :
        else
            echo "cancelled"
            exit 0
        fi
    else
        read -r -p "You are committing on $branch are you sure? y/n:" dec
        if [[ "$dec" == "y" ]]; then
            :
        else
            echo "cancelled"
            exit 0
        fi
    fi

# Show what will be added, so you can spot files you don't want
echo "These changes will be added:"
git status --short

read -r -p "Are you sure to add, commit and push all? (y/n): " decision

if [[ "$decision" == "y" || "$decision" == "Y" ]]; then
    git add . && git commit -m "$commit_msg" && git push
else
    echo "cancelled"
    exit 0
fi
