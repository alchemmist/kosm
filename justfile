golangci := 'GOTOOLCHAIN=go1.26.10 go run github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.12.2'

build:
    go build -o bin/kosm ./cmd/kosm

install:
    go install ./cmd/kosm

qg *args:
    uvx --from quality-graph-cli==0.2.7 --with quality-graph-github==0.2.7 qg {{args}}

lint:
    {{golangci}} run ./...

test:
    go test ./...

fmt:
    {{golangci}} fmt ./...

fmt-check:
    {{golangci}} fmt --diff ./...
