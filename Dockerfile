# Build stage
FROM rust:1.70 as builder

WORKDIR /usr/src/app

# Install protobuf compiler
RUN apt-get update && apt-get install -y protobuf-compiler

# Copy and build dependencies first for caching
COPY Cargo.toml .
COPY proto proto
RUN mkdir src && echo "fn main() {}" > src/main.rs
RUN cargo build --release

# Now copy the real source code
COPY src src

# Rebuild with actual code
RUN cargo build --release

# Runtime stage
FROM debian:bullseye-slim

RUN apt-get update && apt-get install -y \
    libssl-dev \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=builder /usr/src/app/target/release/rust-grpc-websocket /app/
COPY migrations /app/migrations

# Create and set up database directory
RUN mkdir -p /data && touch /data/app.db

ENV DATABASE_URL=/data/app.db

EXPOSE 8080 50051

CMD ["/app/rust-grpc-websocket"]