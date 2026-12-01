#!/bin/sh

# A basic install script for pokemon-colorscripts

if [ $1 = "--help" ]; then
  echo "Usage: install.sh [INSTALL_DIR] [BIN_DIR]"
  echo "INSTALL_DIR: The directory where the pokemon-colorscripts will be installed (default: /usr/local/opt)"
  echo "BIN_DIR: The directory where the symlink to the pokemon-colorscripts.py will be created (default: /usr/local/bin)"
  exit 0
fi

INSTALL_DIR=$1
if [ -z "$INSTALL_DIR" ]; then
  INSTALL_DIR='/usr/local/opt'
fi
BIN_DIR=$2
if [ -z "$BIN_DIR" ]; then
  BIN_DIR='/usr/local/bin'
fi

#deleting directory if it already exists
rm -rf "$INSTALL_DIR/pokemon-colorscripts" || return 1

# making the necessary folder structure
mkdir -p $INSTALL_DIR/pokemon-colorscripts || return 1
mkdir -p $BIN_DIR || return 1

SCRIPT_DIR=$(dirname "$0")

# moving all the files to appropriate locations
cp -rf "$SCRIPT_DIR/colorscripts" $INSTALL_DIR/pokemon-colorscripts || return 1
cp "$SCRIPT_DIR/pokemon-colorscripts.py" $INSTALL_DIR/pokemon-colorscripts || return 1
cp "$SCRIPT_DIR/pokemon.json" $INSTALL_DIR/pokemon-colorscripts || return 1
cp "$SCRIPT_DIR/legendaries.json" $INSTALL_DIR/pokemon-colorscripts || return 1

# create symlink in bin directory
rm -rf "$BIN_DIR/pokemon-colorscripts" || return 1
ln -s $INSTALL_DIR/pokemon-colorscripts/pokemon-colorscripts.py $BIN_DIR/pokemon-colorscripts

