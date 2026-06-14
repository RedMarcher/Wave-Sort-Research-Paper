.PHONY: all clean

OUTDIR = output

all: $(OUTDIR)/main.pdf

$(OUTDIR)/main.pdf: main.tex $(wildcard sections/*.tex) sample.bib wlpeerj.cls $(wildcard Fig*.pdf) $(wildcard Fig*.png)
	latexmk -pdf -interaction=nonstopmode -outdir=$(OUTDIR) main.tex

clean:
	latexmk -c -outdir=$(OUTDIR)
	rm -f $(OUTDIR)/*.bbl
