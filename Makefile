PROTO_FILE = proto/recommendations/v1/recommendations.proto

.PHONY: generate generate-go generate-python

generate: generate-go generate-python

generate-go:
	mkdir -p gen/go
	protoc -I proto \
		--go_out=gen/go \
		--go_opt=paths=source_relative \
		--go-grpc_out=gen/go \
		--go-grpc_opt=paths=source_relative \
		$(PROTO_FILE)

generate-python:
	mkdir -p gen/python
	uv run --no-project --with grpcio-tools python -m grpc_tools.protoc \
		-I proto \
		--python_out=gen/python \
		--pyi_out=gen/python \
		--grpc_python_out=gen/python \
		$(PROTO_FILE)
	touch gen/python/recommendations/__init__.py
	touch gen/python/recommendations/v1/__init__.py
	touch gen/python/recommendations/py.typed
