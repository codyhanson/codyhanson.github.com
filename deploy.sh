#!/usr/bin/env bash
set -e
#build
hugo 

#commit to hugo branch
git add public
git commit -m "hugo build, and deploy"
git push

#deploy site
git subtree push --prefix public origin master
