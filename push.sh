#!/usr/bin/env bash
set -e

if [[ -n "$(jj log -r '@ & ~empty()' --no-graph -T 'commit_id')" ]]; then
    echo "現在のchangeに変更があります。先に jj new を実行してください。"
    exit 1
fi

if [[ -n "$(jj log -r 'ancestors(@-) & conflicts()' --no-graph -T 'commit_id')" ]]; then
    echo "公開予定の履歴に未解決のコンフリクトがあります。"
    exit 1
fi

jj bookmark set master -r @-
jj git push --remote origin -b master