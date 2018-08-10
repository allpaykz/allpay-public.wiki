#!/bin/bash

git add -A && git ci -am "Updated" && git push origin &&
    printf '#########\n\n    pushed to origin done. It can be found here : https://github.com/allpaykz/allpay-public/wiki\n'
