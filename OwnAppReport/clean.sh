#!/bin/bash
# Clean auxiliary LaTeX compilation files recursively

find . -type f \( \
    -name "*.toc" -o \
    -name "*.out" -o \
    -name "*.aux" -o \
    -name "*.log" -o \
    -name "*.bak" -o \
    -name "*.lof" -o \
    -name "*.lot" -o \
    -name "*.gz"  -o \
    -name "*.blg" -o \
    -name "*.bbl" -o \
    -name "*.fls" -o \
    -name "*.spl" -o \
    -name "*.nav" -o \
    -name "*.snm" -o \
    -name "*.vrb" -o \
    -name "*.fdb_latexmk" \
\) -delete

echo "Cleaned auxiliary LaTeX files."
