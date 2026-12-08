#!/usr/bin/env bash
set -e

if [[ "$(jj log -r '@ & ~empty()' --no-graph -T 'commit_id')" != "" ]]; then
    echo "現在のchangeに変更があります。先に jj new を実行してください。"
    exit 1
fi

jj bookmark set master -r @-
git push origin master