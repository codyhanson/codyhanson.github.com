#!/usr/bin/env bash
set -e
hugo 
git add public
git commit -m "hugo build, and deploy"
git subtree push --prefix public origin master
