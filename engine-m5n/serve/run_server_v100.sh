#!/bin/bash
# V100 (sm_70, 2x 32GB) launcher for Mistral 5 Nano (engine-m5n)
# Example:
#   CUDA_VISIBLE_DEVICES=1,2 bash engine-m5n/serve/run_server_v100.sh \
#     --model /path/to/NemoChonk-Nano-95B-A7B-Preview-MXFP4.gguf \
#     --alias mistral5-nano --host 0.0.0.0 --port 8084 -c 128k
D=$(cd "$(dirname "$0")/.." && pwd)
export M5N_BIN="${M5N_BIN:-$D/build-v100/m5n}"
export M5N_TOK="${M5N_TOK:-$D/serve/m5n_tok}"
export M5N_VIS="${M5N_VIS:-$D/serve/m5n_vis}"
export M5N_PF_HALF="${M5N_PF_HALF:-auto}"
exec bash "$D/serve/run_server.sh" "$@"
