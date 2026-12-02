
# Stage 1: Builder
FROM rust:1.100.1-slim-trixie AS builder

WORKDIR /app

COPY Cargo.toml Cargo.lock ./
COPY src ./src

RUN cargo build --release

# Stage 2: Runtime
FROM debian:trixie-slim

WORKDIR /app

COPY --from=builder /app/target/release/rust-system-info .

CMD ["./rust-system-info"]
