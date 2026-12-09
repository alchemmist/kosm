build:
    go build -o bin/kosm ./cmd/kosm

install: build
    go install ./cmd/kosm
