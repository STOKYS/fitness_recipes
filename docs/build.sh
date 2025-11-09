#!/bin/bash

help () {
    echo "
    --help  ... prints this message.\n
    --clean ... removes all files except bibliography and .tex file
    --build ... just generates the .pdf file! DOES NOT CLEAN.
    "
}

# Finds files in current directory with mentioned names and excludes (!) them from the -delete command
clean () {
    find . ! -name "documentation.tex" ! -name "bibliography.bib" ! -name "build.sh" -delete
}

build () {
    pdflatex documentation.tex
    bibtex documentation.tex
    pdflatex documentation.tex
    pdflatex documentation.tex
}

# Checks the number of arguments passed
if [ "$#" -gt 1 ]; then
    echo "ERROR! Incorrect number of arguments."
    help
    exit
fi

if [ "$1" = "--help" ]; then
    help
    exit
fi

if [ "$1" = "--clean" ]; then
    clean
    exit
fi

if [ "$1" = "--build" ]; then
    build
    exit
fi

clean
build
exit

