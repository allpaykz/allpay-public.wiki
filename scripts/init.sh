#!/bin/bash

printf 'setting remote origin...'
git remote remove origin
git remote add origin git@github.com:allpaykz/allpay-public.wiki.git
echo 'done'

printf 'setting remote beta...'
git remote remove beta
git remote add beta git@github.com:allpaykz/documentation-beta.wiki.git
echo 'done'
