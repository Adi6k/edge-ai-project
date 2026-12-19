# Course Project: The Complete Smart Doorbell. Team 27 (ABSolut)

Members: Siddharth Chandrashekar, Adithya Mahadev, Bahuleya Mahesh, Praharsh Gautam.
`README.md` is the instructor's kit README (unchanged).

## What is where
| Item | File |
|---|---|
| Notebook with outputs (both models, our own quantiser, the twin) | `project_models.ipynb` |
| Models | `model_word.npz`, `model_gesture.npz` |
| Board sketch as uploaded | `doorbell_system/` (`doorbell_system.ino`, `door_logic.h`, `mlp.h`, `features.h`, `word_model.h`, `gesture_model.h`) |
| Hub | `hub/` (`app.py`, `reply.py`) |
| Board runs (valid), with their scores | `run_27_*.json`, `run_27_*_score.json` |
| Board measurements | `board_check.json` |
| Failed and test runs, kept on purpose | `diagnostics/` |
| Starting the laptop servers | `start_demo.sh` |

## Runs
| File | What it is |
|---|---|
| `run_27_baseline.json` | day 1 before (`gest_need=2`, flash + c) |
| `run_27_final.json` | day 1 after (`gest_need=3`) |
| `run_27_day2_day2_baseline.json`, `run_27_day2_day2_final.json` | day 2 before and after |
| `run_27_sram_simd.json`, `run_27_day2_sram_simd.json` | final setup: both models in SRAM, kernel simd, with the hub |
| `run_27_day3_demo_rehearsal.json` | an unseen day, final setup, with the hub |
| `run_27_hubtest.json` | 60 s hub wiring test |

## Changes we made to the kit
- `doorbell_system.ino`: bigger USB receive buffer (`Serial.setRxBufferSize(32768)`); both models start in SRAM with the `simd` kernel.
- `door_logic.h`: `gest_need` default 2 to 3.
- `play_scene.py`: each tick is sent in 64-byte pieces (`SEND_CHUNK`); the board lost bytes otherwise.
- `hub/reply.py`: the template reply also says the visitor count.
- The hub runs on port 8010 here (port 8000 was already in use on our laptop).

## AI assistance
Parts of this work were done with Claude (an AI assistant): the five quantiser functions (marked in the notebook),
the board scripts and runs, and the first draft of the report. The LLM log and the details are in the report.
