# Build resume.pdf using latexmk

PDF=resume.pdf
TEX=resume.tex

all: pdf

pdf:
	latexmk -pdf -interaction=nonstopmode -file-line-error -halt-on-error -outdir=. $(TEX)

xe:
	latexmk -xelatex -interaction=nonstopmode -file-line-error -halt-on-error -outdir=. $(TEX)

watch:
	latexmk -pvc -pdf -interaction=nonstopmode -file-line-error -halt-on-error $(TEX)

clean:
	latexmk -C
