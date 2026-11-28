FROM debian:bookworm-slim AS builder
RUN apt-get update && apt-get install -y curl git gcc ca-certificates && rm -rf /var/lib/apt/lists/*
RUN curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh -s -- -y --default-toolchain leanprover/lean4:v4.14.0
ENV PATH="/root/.elan/bin:${PATH}"
WORKDIR /build
COPY . .
RUN lake build

FROM gcr.io/distroless/cc-debian12
COPY --from=builder /build/.lake/build/bin/ccp_node /usr/local/bin/ccp_node
ENTRYPOINT ["/usr/local/bin/ccp_node"]
CMD ["--charter"]
