FROM ubuntu:24.04 AS build
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake pkg-config libdrogon-dev libjsoncpp-dev uuid-dev zlib1g-dev libssl-dev libpq-dev \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
COPY . .
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF \
    && cmake --build build --parallel

FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive STATIC_DIR=/app/static PORT=8080
RUN apt-get update && apt-get install -y --no-install-recommends \
    libdrogon1t64 libpq5 libjsoncpp25 libssl3 ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=build /src/build/eduquality /app/eduquality
COPY static/ /app/static/
EXPOSE 8080
CMD ["/app/eduquality"]
