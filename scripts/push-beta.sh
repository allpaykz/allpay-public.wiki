#!/bin/bash

git add -A && git ci -am "Updated" && git push beta &&
    echo 'pushed to beta which can be found here : https://github.com/allpaykz/documentation-beta/wiki'
