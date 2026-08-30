SOURCES := $(wildcard resumes/*.typ)
PDFS := $(patsubst resumes/%.typ,build/%.pdf,$(SOURCES))
DEPS := lib.typ $(wildcard data/*.typ src/*.typ src/style/*.typ)

.PHONY: all clean

all: $(PDFS)

build/%.pdf: resumes/%.typ $(DEPS)
	@mkdir -p build
	typst compile --root . $< $@

clean:
	rm -f $(PDFS)
