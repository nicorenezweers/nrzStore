# NVIDIA-GPU fuer nrzMedia (Kodieren mit NVENC, z. B. GeForce GTX 1650 Ti):
# Nur wenn der Host einen NVIDIA-Treiber hat und Docker die Laufzeit "nvidia" kennt
# (nvidia-container-toolkit), startet der Container mit ihr. Sonst bleibt es bei runc und
# nrzMedia kodiert wie bisher mit der CPU - die App startet also auch ohne GPU.
APP_NRZ_MEDIA_DOCKER_RUNTIME="runc"
if [ -e /dev/nvidiactl ] && command -v docker >/dev/null 2>&1 &&
  docker info --format '{{json .Runtimes}}' 2>/dev/null | grep -q '"nvidia"'; then
  APP_NRZ_MEDIA_DOCKER_RUNTIME="nvidia"
fi
export APP_NRZ_MEDIA_DOCKER_RUNTIME
