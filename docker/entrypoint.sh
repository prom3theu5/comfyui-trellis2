#!/usr/bin/env bash

emphatic_echo() {
  BOLD="\033[1m"
  RESET="\033[0m"

  echo -e "${BOLD}$1${RESET}"
}

## CREATE MODEL DIRS
emphatic_echo "Creating directories for models..."
MODEL_DIRECTORIES=(
  "audio_encoders"
  "checkpoints"
  "clip"
  "clip_vision"
  "configs"
  "controlnet"
  "diffusers"
  "diffusion_models"
  "embeddings"
  "gligen"
  "hypernetworks"
  "loras"
  "photomaker"
  "style_models"
  "text_encoders"
  "unet"
  "upscale_models"
  "vae"
  "vae_approx"
)
for MODEL_DIRECTORY in ${MODEL_DIRECTORIES[@]}; do
  mkdir -p ${MODELS_DIR}/$MODEL_DIRECTORY
done

exec ${PYTHON_EXEC} \
    main.py \
    --listen "0.0.0.0" \
    --port "8188" \
    --disable-auto-launch \
    "$@"