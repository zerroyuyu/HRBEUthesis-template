#
# HRBEU 学位论文模板 Makefile（XeLaTeX）
#

MAIN = main

all:
	xelatex $(MAIN).tex
	-bibtex $(MAIN)
	xelatex $(MAIN).tex
	xelatex $(MAIN).tex

quick:
	xelatex $(MAIN).tex

clean:
	-rm -f *.aux *.bbl *.blg *.log *.out *.toc *.toe *.lof *.lot
	-rm -f *.thm *.fen *.ten *.aen *.fls *.fdb_latexmk *.synctex.gz
	-rm -f body/*.aux appendix/*.aux preface/*.aux setup/*.aux reference/*.aux

distclean: clean
	-rm -f $(MAIN).pdf

.PHONY: all quick clean distclean
