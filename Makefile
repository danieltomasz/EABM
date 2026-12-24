VENV := .venv
export QUARTO_PYTHON := $(CURDIR)/$(VENV)/bin/python
# Hide user-level Jupyter kernels, otherwise Quarto may pick one from another project
export JUPYTER_DATA_DIR := $(CURDIR)/$(VENV)/share/jupyter

.PHONY: pdf typst env clean

pdf: env
	quarto render --profile pdf --to pdf

# Same book with a more modern layout, no LaTeX needed
typst: env
	quarto render --profile typst --to typst

env: $(VENV)/.installed

$(VENV)/.installed: requirements.txt
	uv venv --allow-existing --python 3.13 $(VENV)
	uv pip install --python $(VENV) -r requirements.txt jupyter
	touch $@

clean:
	rm -rf _pdf _typst
