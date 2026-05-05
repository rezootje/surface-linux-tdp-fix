# Surface Laptop 4 Intel TDP Fix

Fixes the "200MHz death spiral" on Surface Laptop 4 devices running Linux. 

## The Problem
Surface firmware pulls a hard-coded 200MHz throttle (PROCHOT) when the chassis or VRMs hit a specific temperature. Pop!_OS and other distros often try to push the CPU to 60W, which triggers this panic almost instantly.

## The Solution
This script caps the CPU power at **15W (PL1)** and **25W (PL2)**. This keeps the device cool enough to stay fast without ever tripping the 200MHz firmware brake.

## Installation
1. Clone this repo.
2. Run `chmod +x install.sh`.
3. Run `./install.sh`.