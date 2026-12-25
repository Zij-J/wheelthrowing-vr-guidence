FROM nvidia/cuda:11.3.1-cudnn8-devel-ubuntu20.04
# CUDA 11.3 supplies the runtime/toolchain required by RotGS extensions.
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends git python3 python3-pip python3-dev && \
    ln -s /usr/bin/python3 /usr/bin/python && \
    rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir torch==1.12.1+cu113 torchvision==0.13.1+cu113 --extra-index-url https://download.pytorch.org/whl/cu113
ENV TORCH_CUDA_ARCH_LIST="7.0;7.5;8.0;8.6+PTX"
# Pin Open3D for Python 3.8 and retry/purge downloads to avoid stale or timed-out wheels.
RUN pip cache purge && pip install --no-cache-dir --timeout 1200 --retries 10 plyfile tqdm opencv-python joblib open3d==0.15.2 imageio e3nn==0.5.6 einops==0.6.1 yacs
RUN git clone --depth 1 --recursive https://github.com/kyuminKim00/RotGS.git /tmp/rotgs && \
    pip install --no-cache-dir /tmp/rotgs/submodules/diff-gaussian-rasterization /tmp/rotgs/submodules/simple-knn /tmp/rotgs/submodules/fused-ssim && \
    rm -rf /tmp/rotgs
WORKDIR /app
