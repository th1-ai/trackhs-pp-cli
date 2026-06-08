.PHONY: build test lint install clean

build:
	go build -o bin/trackhs-pp-cli ./cmd/trackhs-pp-cli

test:
	go test ./...

lint:
	golangci-lint run

install:
	go install ./cmd/trackhs-pp-cli

clean:
	rm -rf bin/

build-mcp:
	go build -o bin/trackhs-pp-mcp ./cmd/trackhs-pp-mcp

install-mcp:
	go install ./cmd/trackhs-pp-mcp

build-all: build build-mcp
