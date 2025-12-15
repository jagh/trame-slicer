# Dockerfile for trame-slicer with web browser access
FROM python:3.10-slim

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    VTK_USE_OFFSCREEN=1 \
    MESA_GL_VERSION_OVERRIDE=3.3 \
    LIBGL_ALWAYS_SOFTWARE=1 \
    GALLIUM_DRIVER=llvmpipe

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    # OpenGL and Mesa libraries (updated for Debian Trixie)
    libosmesa6 \
    libgl1 \
    libglx-mesa0 \
    libglu1-mesa \
    mesa-utils \
    # X11 and rendering
    libxrender1 \
    libxext6 \
    libsm6 \
    libice6 \
    libxrandr2 \
    libxinerama1 \
    libxcursor1 \
    libxi6 \
    # Other utilities
    libgomp1 \
    libglib2.0-0 \
    wget \
    curl \
    git \
    # Cleanup
    && rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /app

# Copy project files
COPY pyproject.toml README.md MANIFEST.in ./
COPY trame_slicer ./trame_slicer

# Install Python packages
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -e . && \
    pip install --no-cache-dir jupyter jupyterlab && \
    pip install --no-cache-dir nibabel SimpleITK matplotlib

# Download and install vtk_mrml wheel
RUN wget https://github.com/KitwareMedical/trame-slicer/releases/download/v1.4.0/vtk_mrml-9.4.0-cp310-cp310-manylinux_2_35_x86_64.whl && \
    pip install --no-cache-dir vtk_mrml-9.4.0-cp310-cp310-manylinux_2_35_x86_64.whl && \
    rm vtk_mrml-9.4.0-cp310-cp310-manylinux_2_35_x86_64.whl

# Copy examples
COPY examples ./examples

# Create data directory
RUN mkdir -p /data

# Expose ports for Jupyter and trame
EXPOSE 8888 8080

# Set up entrypoint
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]

