#!/bin/sh

DOTFILES_DIR=$(cd $(dirname $0); pwd)
GITCONFIG_LOCAL=${HOME}/.gitconfig.local

function link() {
  SRC_FILE=${DOTFILES_DIR/#${HOME}/.}/$1
  LNK_FILE=${HOME}/${1/dot\./\.}
  DATE=`date +"%Y%m%d_%H%M%S"`

  # if a file exists, backup it
  if [ -f $LNK_FILE ]; then
    if [ ! -L $LNK_FILE ]; then
      mv ${LNK_FILE} ${LNK_FILE}.${DATE}
    fi
  fi

  # make a symbolic link
  echo 'make a link from' $LNK_FILE 'to' $SRC_FILE
  ln -sf ${SRC_FILE} ${LNK_FILE}
}

for file in ${DOTFILES_DIR}/dot.*; do
  link `basename $file`
done

# create .gitconfig.local
if [ ! -f ${GITCONFIG_LOCAL} ]; then
  cat <<EOF > ${GITCONFIG_LOCAL}
[user]
        email = foo@bar
        name = Foo Bar
EOF
fi
