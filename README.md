# RP-Delta

A split 75% hotswap keyboard PCB with an RP2040 on each half. It is a modern take on the layout of the original DeltaSplit75.

![RP-Delta render](images/split.png)

> **Untested design.** The files here have not been confirmed on a built board, and the firmware has not been confirmed on hardware. Order a small batch first.

## Specs

| | |
|---|---|
| MCU | 2x RP2040, one per half |
| Flash | 2x W25Q128JVS (16 MB) |
| Switches | Kailh hotswap sockets, MX compatible |
| USB | 4x USB-C: one for the computer and one for the link on each half |
| Power | AMS1117-3.3 and SS24 on each half |
| Assembly | Surface-mount parts on the back. The two debug pin headers are the only through-hole parts and can be left off |
| Mounting | 11x M2 holes |
| Firmware | QMK with VIA enabled |

The PCB is made as one panel. Snap it at the mouse bites to get two halves.

| Top | Back |
|---|---|
| ![Top](images/top.png) | ![Back](images/back.png) |

![Layout](images/layout.png)

Images show rev B.

## Pick a version

| | Rev A | Rev B |
|---|---|---|
| Keys in firmware | 85 | 86 |
| Files | [`pcb/rev-a`](pcb/rev-a) | [`pcb/rev-b`](pcb/rev-b) |
| Difference | Two 3u spacebars, closer to the original | Extra navigation keys on the right edge |

Both have the same outline and mounting holes. Switch plates are different, so see [`docs/PLATES.md`](docs/PLATES.md). Never mix halves from different versions.

Each folder has KiCad 10 source, gerbers, BOM, placement file, schematic PDF and a STEP model.

## Safety

- **Connect only one half to a computer at a time.** The link cable carries 5 V between the halves.
- The link ports use USB-C connectors but carry a serial signal, not USB. Only connect them to each other.

## Known issues

- KiCad's design check reports no rule errors and one unconnected item on each version: a metal shell tab on one link port (J5 on rev A, J7 on rev B) is not tied to ground.
- Check part stock and part rotations before ordering.

## Firmware

```sh
make validate
make compile REV=rev_b QMK=/path/to/qmk_firmware
```

Hold BOOT while plugging in each half, then copy the UF2 file to the drive that appears. Pin details are in [`docs/NETLIST.md`](docs/NETLIST.md), which was written from rev A.

## Credits

- **Original DeltaSplit75:** the layout idea comes from this earlier keyboard. Its [case files](https://github.com/xyxjj/DeltaSplit75-Case-files) are not included here. I don't have its creator's name confirmed. If that's you, please open an issue so you can be credited properly.
- **RP2040 PCB design:** Ahsan Mehmood Awan ([Fiverr](https://www.fiverr.com/pcbdesign_engr))
- **Firmware and project:** Mario Rivas

This is not an official DeltaSplit75 release.

## License

The RP2040 PCB, firmware configuration and documentation are under the [MIT License](LICENSE). It does not cover the original DeltaSplit75, QMK, or third-party footprints and 3D models, which keep their own terms.
