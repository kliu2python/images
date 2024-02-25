tag_name := 1.0.34
BASE_IMAGE := 10.160.16.60/emulator-cloud/vnc-base:latest
DOCKER_IMAGE := 10.160.16.60/emulator-cloud/emulator_cloud:$(tag_name)

all: build_docker_image

pull_base_image:
	docker pull ${BASE_IMAGE}

check_image_local: pull_base_image
	docker image ls

build_docker_image: check_image_local
	docker build -t $(DOCKER_IMAGE) .

push_docker_image: build_docker_image
	docker push $(DOCKER_IMAGE)
