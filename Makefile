BINARY := kosm

.PHONY: build install

build:
	go build -o bin/$(BINARY) ./cmd/$(BINARY)

install: build
	go install ./cmd/$(BINARY)
