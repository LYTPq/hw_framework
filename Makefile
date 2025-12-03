.PHONY: readme setup download convert train eval show
PYTHON=./venv/bin/python


readme:
	@echo "I trained a Russian POS+parser model with spacy on the UD Russian Taiga treebank. I stopped training progress on 1/3 because it took too much time(my dataset was too big, thats why I deleted the file). I really wanted to make spacy work with nvidia gpu via cuda and pytorch, but it didn't work out(idk why, my cuda works with whisper model but not spicy). TAG accuracy: 95.0%, POS: 95.4%, MORPH: 89.6%. The model handles common dependencies (nsubj, obj, amod) well, but struggles with rare relations (orphan, dep, dislocated, list)."

setup:
	python3 -m venv venv
	./venv/bin/pip install -U spacy
	
download:
	./scripts/download_data.sh
convert:
	./scripts/convert_data.sh

train:
	$(PYTHON) -m spacy train config/config.cfg --output models \
		--paths.train data/spacy/train.spacy \
		--paths.dev data/spacy/dev.spacy

eval:
	$(PYTHON) -m spacy evaluate models/model-best data/spacy/test.spacy
show:
	$(PYTHON)  scripts/show.py	
