# NVIDIA-GPU fuer nrzWebcam (z. B. GeForce GTX 1050 Ti): rendern (Chromium/Vulkan) und kodieren (NVENC).
# Nur wenn der Host einen NVIDIA-Treiber hat und Docker die Laufzeit "nvidia" kennt
# (nvidia-container-toolkit), starten die Container mit ihr. Sonst bleibt es bei runc:
# Chromium rendert dann mit der CPU (SwiftShader), ffmpeg kodiert mit x264 – die App laeuft trotzdem.
APP_NRZ_WEBCAM_DOCKER_RUNTIME="runc"
APP_NRZ_WEBCAM_ANGLE="swiftshader"
# Vulkan-Treiber fuer Chromium: ohne GPU der mitgelieferte SwiftShader (CPU), sonst NVIDIA
APP_NRZ_WEBCAM_VK_ICD="/headless-shell/vk_swiftshader_icd.json"
if [ -e /dev/nvidiactl ] && command -v docker >/dev/null 2>&1 &&
  docker info --format '{{json .Runtimes}}' 2>/dev/null | grep -q '"nvidia"'; then
  APP_NRZ_WEBCAM_DOCKER_RUNTIME="nvidia"
  APP_NRZ_WEBCAM_ANGLE="vulkan"
  APP_NRZ_WEBCAM_VK_ICD="/gpu/nvidia_icd.json"
fi
export APP_NRZ_WEBCAM_DOCKER_RUNTIME APP_NRZ_WEBCAM_ANGLE APP_NRZ_WEBCAM_VK_ICD
