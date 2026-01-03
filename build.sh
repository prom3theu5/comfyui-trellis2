#!/usr/bin/env bash

set -e

build_base() {
    echo "Building base layer"
    docker build -t comfyui-runtime-base -f Dockerfile.base .
}

build_comfyui() {
    echo "Building ComfyUI layer"
    docker build -t comfyui-app -f Dockerfile.comfyui .
}

build_trellis2() {
    echo "Building Trellis2 feature pack layer"
    docker build -t comfyui-feature-pack-trellis2 -f Dockerfile.trellis2 .
}

build_runtime() {
    echo "Building final runtime image with Trellis2 feature pack"
    docker build -t comfyui-app-trellis2 -f Dockerfile.runtime . --build-arg FEATURE_PACK=trellis2
}

pushd ./docker

build_base
build_comfyui
build_trellis2
build_runtime

echo "Build complete: comfyui-app-trellis2"
echo "To run: docker run -it --rm -p 8188:8188 comfyui-app-trellis2"

popd