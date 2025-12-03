#!/usr/bin/env python3

import spacy

nlp = spacy.load("models/model-best")

sentences = [
    "Сегодня была прекрасная погода.",
    "Любовь выскочила перед нами, как из-под земли выскакивает убийца в переулке, и поразила нас сразу обоих!",
    "Что бы делало твое добро, если бы не существовало зла?"
]

for sent in sentences:
    doc = nlp(sent)
    print(f"\nSentence: {sent}")
    print(f"{'TOKEN':15} {'POS':8} {'TAG':12} MORPH")
    for tok in doc:
        print(f"{tok.text:15} {tok.pos_:8} {tok.tag_:12} {tok.morph}")

