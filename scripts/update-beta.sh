#!/bin/bash

git add -A && git ci -am "Updated" && git push beta &&
    printf '#########\n\n    pushed to beta done. It can be found here : https://github.com/allpaykz/documentation-beta/wiki\n'
