#!/bin/bash
tag=$(git tag |tail -1)
release_file="Kindle_Collections-$tag.zip"
zip "${release_file}" . -r --exclude @exclude.lst
