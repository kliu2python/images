tag_name := latest
DOCKER_IMAGE := 10.160.16.60/emulator-cloud/vnc-base:$(tag_name)

all: build_docker_image

build_docker_image:
	docker build -t $(DOCKER_IMAGE) .

push_docker_image: build_docker_image
	docker push $(DOCKER_IMAGE)
