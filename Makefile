# Auto-detects your .qmd file (assumes one per project)
SLIDES = $(basename $(wildcard *.qmd))

render:
	quarto render $(SLIDES).qmd

pdf: render
	npx decktape reveal $(SLIDES).html $(SLIDES).pdf --size 1123x794

clean:
	rm -rf $(SLIDES)_files $(SLIDES).html $(SLIDES).pdf
