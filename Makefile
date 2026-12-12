all: buildthemes

IMAGE ?= sky-mint-themes
DIST ?= $(CURDIR)/dist
DOCKER_USER ?= $(shell id -u):$(shell id -g)

.PHONY: all buildthemes clean docker docker-build docker-export

buildthemes:
	@echo "Building the themes"
	./generate-themes.py

clean:
	rm -rf usr

docker: docker-export

docker-build:
	docker build -t $(IMAGE) .

docker-export: docker-build
	rm -rf "$(DIST)"
	mkdir -p "$(DIST)"
	docker run --rm --user "$(DOCKER_USER)" -v "$(DIST):/out" $(IMAGE)
