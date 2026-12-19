#!/bin/sh

set -eu

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends \
	build-essential \
	bison \
	ca-certificates \
	ccache \
	clang \
	curl \
	device-tree-compiler \
	ecdsautils \
	file \
	flex \
	gawk \
	gettext \
	git \
	jq \
	libelf-dev \
	libicu-dev \
	libncurses-dev \
	libssl-dev \
	llvm \
	lua-check \
	openssh-client \
	patch \
	pkg-config \
	python3 \
	python3-dev \
	python3-pyelftools \
	python3-setuptools \
	python3-yaml \
	python-is-python3 \
	qemu-utils \
	rsync \
	shellcheck \
	subversion \
	sudo \
	swig \
	time \
	u-boot-tools \
	unzip \
	wget \
	zlib1g-dev

apt-get clean
rm -rf /var/lib/apt/lists/*
