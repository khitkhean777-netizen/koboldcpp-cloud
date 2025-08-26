FROM debian:bookworm-slim

# Install build tools
RUN apt-get update && apt-get install -y \
    git build-essential cmake wget python3 python3-pip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Clone KoboldCPP
RUN git clone https://github.com/LostRuins/koboldcpp .
RUN make -j4

# Download GGUF model (Gemma 2B quantized)
RUN wget https://huggingface.co/bartowski/gemma-2b-GGUF/resolve/main/gemma-2b.Q4_K_M.gguf -O /app/model.gguf

EXPOSE 5001
CMD ["./koboldcpp", "--model", "model.gguf", "--host", "0.0.0.0", "--port", "5001"]