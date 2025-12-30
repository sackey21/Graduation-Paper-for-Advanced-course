TEX2DVI = platex -shell-escape
DVI2PDF = dvipdfmx
BIB2DVI = -pbibtex

TEX = $(wildcard *.tex)
BIB = $(wildcard *.bib)
FIGDIR = fig
TEXDIR = chapter
SVG = $(wildcard $(FIGDIR)/*.svg)
EPS = $(wildcard $(FIGDIR)/*.eps)
PDF = $(wildcard $(FIGDIR)/*.pdf)
PNG = $(wildcard $(FIGDIR)/*.png)
CHAP = $(wildcard $(TEXDIR)/*.tex)


.SUFFIXES: .pdf .dvi .tex .svg .eps .png

pdf:$(TEX:.tex=.pdf)
dvi:$(TEX:.tex=.dvi)
png:$(SVG:.svg=.png) $(EPS:.eps=.png) $(PDF:.pdf=.png)# スライド用

$(TEX:.tex=.dvi):$(SVG:.svg=.pdf) $(EPS:.eps=.pdf) $(PDF) $(PNG) $(BIB) $(CHAP) body/*.tex

.tex.dvi:
	$(TEX2DVI) $<
	$(BIB2DVI) $*
	$(TEX2DVI) $<
	$(TEX2DVI) $<
.dvi.pdf:
	$(DVI2PDF) $<
	rm -f $(TEX:.tex=.dvi)
	rm -f $(TEX:.tex=.aux)
	rm -f $(TEX:.tex=.log)
	rm -f $(TEX:.tex=.bbl)
	rm -f $(TEX:.tex=.blg)
	rm -f $(TEX:.tex=.lot)
	rm -f $(TEX:.tex=.lof)
	rm -f $(TEX:.tex=.out)
	rm -f $(TEX:.tex=.toc)
	rm -f body/*.aux

.eps.pdf:
	epstopdf $<
.svg.pdf:
	LC_ALL=C inkscape $< -D --export-pdf=$@
.eps.png .svg.png .pdf.png:
	LC_ALL=C inkscape $< -D --export-png=$@



clean:
	rm -f $(TEX:.tex=.pdf)
	rm -f $(TEX:.tex=.dvi)
	rm -f $(TEX:.tex=.aux)
	rm -f $(TEX:.tex=.log)
	rm -f $(TEX:.tex=.bbl)
	rm -f $(TEX:.tex=.blg)
	rm -f $(TEX:.tex=.lot)
	rm -f $(TEX:.tex=.lof)
	rm -f $(TEX:.tex=.out)
	rm -f $(TEX:.tex=.toc)
	rm -f body/*.aux
cleanall: clean
	rm -f $(SVG:.svg=.pdf)
	rm -f $(EPS:.eps=.pdf)
	rm -f $(SVG:.svg=.png)
	rm -f $(EPS:.eps=.png)
	rm -f *~
