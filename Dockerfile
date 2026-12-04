
# ==========================================
# Stage 1: Build
# ==========================================
FROM ubuntu:24.04 AS build

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    pkg-config \
    libdrogon-dev \
    libjsoncpp-dev \
    libssl-dev \
    uuid-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src

# Copy project source files
COPY . .

# Configure CMake in a clean build directory
RUN cmake -S /src -B /tmp/eduquality-build \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTING=OFF

# Compile application
RUN cmake --build /tmp/eduquality-build --parallel 2


# ==========================================
# Stage 2: Runtime
# ==========================================
FROM ubuntu:24.04 AS runtime

ENV DEBIAN_FRONTEND=noninteractive \
    STATIC_DIR=/app/static \
    PORT=8080

# Install runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libdrogon1t64 \
    libpq5 \
    libjsoncpp25 \
    libssl3 \
    libuuid1 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy compiled executable
COPY --from=build /tmp/eduquality-build/eduquality /app/eduquality

# Prepare static files directory
RUN mkdir -p /app/static/css

# Copy CSS file
COPY --from=build /src/style.css /app/static/css/style.css

EXPOSE 8080

CMD ["/app/eduquality"]



   
   