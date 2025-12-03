#!/usr/bin/env bash
PYTHON=./venv/bin/python

set -e

cat data/raw/UD_Russian-Taiga/ru_taiga-ud-train-*.conllu > data/raw/train.conllu
cp data/raw/UD_Russian-Taiga/ru_taiga-ud-dev.conllu data/raw/dev.conllu
cp data/raw/UD_Russian-Taiga/ru_taiga-ud-test.conllu data/raw/test.conllu

mkdir -p data/spacy

$PYTHON -m spacy convert data/raw/train.conllu data/spacy
$PYTHON -m spacy convert data/raw/dev.conllu data/spacy
$PYTHON -m spacy convert data/raw/test.conllu data/spacy
