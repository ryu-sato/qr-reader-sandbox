#!/bin/bash

## Git LFS needs to be installed after the container is created, otherwise it will not work properly.
git lfs install

## Bash のプロンプトを修正
cat << 'EOF' >> ~/.bashrc
PS1="\[\]\[\e]0;\u: \w\a\]${debian_chroot:+($debian_chroot)}\\[\\033[01;32m\\]\\u\\[\\033[00m\\]:\\[\\033[01;34m\\]\\w\\[\\033[00m\\]\\$ \[\]"
EOF
