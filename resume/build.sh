#!/bin/bash
set -e

# Build the resume using the same latexmk/XeLaTeX command as CI. Latexmk runs
# every pass needed for references and layout in one invocation.
echo "Compiling resume with latexmk and XeLaTeX..."
cd "$(dirname "$0")"
latexmk -xelatex -interaction=nonstopmode -halt-on-error -jobname=Subhransu_Bhattacharjee_PhD_Resume main.tex
cp Subhransu_Bhattacharjee_PhD_Resume.pdf Resume.pdf
echo "PDF compilation successful!"
echo "Generated: Subhransu_Bhattacharjee_PhD_Resume.pdf"
