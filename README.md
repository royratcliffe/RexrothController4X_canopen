# Rexroth Controller 4x CANopen

A CODESYS library for CANopen communication on Rexroth controller platforms.
The library schedules object-dictionary reads and writes, processes CANopen
responses and reports CANopen SDO abort conditions.

Current project version: `0.2.1.0`.

## Overview

The library provides function blocks, interfaces, types and helper functions
for CANopen node communication:

- `CanNode` configures a node identifier and manages communication initialisation
  and startup.
- `SdoClient` processes queued SDO read and write requests.
- `LongSdo1LoadSync` implements an SDO request and provides synchronous,
  one-load request handling.
- `RxMsgProcess` processes received CAN messages.
- Callback interfaces provide notification for SDO reads and writes, emergency
  and heartbeat errors, NMT state changes, PDO consumers and reset requests.

SDO requests are represented by `SdoReq_t` and `SdoReq_ts`, with operations
scheduled through a FIFO queue. Completed requests are released and callback
notifications are dispatched through the registered interfaces.

## Repository layout

```text
project/             CODESYS exported project objects
st/                  Extracted Structured Text sources
RexrothController4X_canopen.xml
                     PLCopen XML project export
```

The `.object` files under `project` are the CODESYS source representation.
Matching Structured Text under `st` provides a readable and reviewable source
copy.

## Requirements

- CODESYS V3.5 SP22 Patch 6
- Rexroth-compatible CANopen hardware or a CODESYS simulation environment
- Git
- Python 3.9 or later
- PowerShell 7 for CODESYS automation scripts

## Opening the project

Open `RexrothController4X_canopen.xml` in CODESYS or import it as the
appropriate CODESYS library/project artefact. Use the CODESYS project
configuration to select the target device and CANopen channel.

The library's default namespace is `RC4X_canopen`, and the project placeholder
is `RC4Xcanopen`.

## Working with source objects

The `.object` files under `project` and the matching Structured Text files
under `st` should be kept synchronised when changing library source. Use the
CODESYS project tools or the repository's project automation to extract and
update source files.

## Testing

Run CODESYS simulation tests from `tests\codesys\run.ps1`. The test environment
requires CODESYS V3.5 SP22 Patch 6 and may require `CODESYS_EXE` or
`CODESYS_INSTANCE_PATH` to be set for the local installation.

## Version and release workflow

Project versions use `Major.Minor.Patch.Build`. Release versions are derived
from reachable Git release tags and applied to the CODESYS project information.
Create GitHub releases only after authenticating the GitHub CLI and confirming
the checkout is clean.

## Licence

This project is licensed under the MIT Licence.
