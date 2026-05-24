# COIN Reproduction Notes

This repository contains a Docker setup for running the COIN code on a shared
CUDA machine.

## Build

```sh
docker build -t coin-repro:torch1.7.1-cu110 .
```

## Run on one GPU

Choose an idle GPU on the host, then pass its device index to Docker.

```sh
docker run --gpus all -it \
  --name uchishiba-coin-repro \
  --shm-size=16g \
  -v "$PWD:/workspace" \
  -w /workspace \
  coin-repro:torch1.7.1-cu110
```

This mounts the repository itself as `/workspace`, so outputs such as `logs/`
remain on the host.

Inside the container, first run a short smoke test:

```sh
bash scripts/run_single.sh logs/smoke_kodim15 15 100
```

Then run a normal single-image experiment:

```sh
bash scripts/run_single.sh logs/kodim15 15 50000
```

## Reproduce the 0.3bpp Kodak setting

The paper's 0.3bpp architecture is `num_layers=10`, `layer_size=28`.

```sh
bash scripts/run_kodak_03bpp.sh logs/kodak_03bpp 50000
```

## Notes

- The paper reports experiments on a single RTX 2080 Ti.
- A free RTX 3090 is a good target on the shared machines.
- The half precision `torch.sin` path requires CUDA, so use an NVIDIA GPU for
  paper-style half precision results.
- Do not commit `logs/`, model checkpoints, or reconstructed images.
