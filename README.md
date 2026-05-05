# Surface Intel TDP Fix on Linux
### WARNING: This has only been slightly tested on a Surface Laptop 4 running Pop!OS. Use at your own risk. 
*most likely* Fixes the "200MHz death spiral" on Surface devices running Linux. 

## The Problem
Surface firmware pulls a hard-coded 200MHz throttle (PROCHOT) when the chassis or VRMs hit a specific temperature. Most linux distro's often try to push the CPU to 60W, which triggers this panic almost instantly when under load.

## The Solution
This script caps the CPU power at **15W (PL1)** and **25W (PL2)**. This should fix any issues and prevent the panic from happening.

## Installation
1. Clone this repo.
2. Run `chmod +x install.sh`.
3. Run `./install.sh`.
