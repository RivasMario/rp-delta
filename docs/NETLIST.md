# RP-Delta netlist (as built, rev A)

Extracted from `pcb/rev-a/kicad/DeltaSplit75 Hotswap Rp2040.kicad_pcb` net-by-net.
Per-half identical (Left = U4 + L-suffix nets; Right = U6 + R-suffix nets).

## RP2040 GPIO map

| Pin | Function | Net (Left) | Net (Right) |
|---|---|---|---|
| 2  | GPIO0 | SPLIT_TX | SPLIT_TX |
| 3  | GPIO1 | SPLIT_RX | SPLIT_RX |
| 4  | GPIO2 | Row0_L | Row0_R |
| 5  | GPIO3 | Row1_L | Row1_R |
| 6  | GPIO4 | Row2_L | Row2_R |
| 7  | GPIO5 | Row3_L | Row3_R |
| 8  | GPIO6 | Row4_L | Row4_R |
| 9  | GPIO7 | Row5_L | Row5_R |
| 11 | GPIO8  | Col0_L | Col0_R |
| 12 | GPIO9  | Col1_L | Col1_R |
| 13 | GPIO10 | Col2_L | Col2_R |
| 14 | GPIO11 | Col3_L | Col3_R |
| 15 | GPIO12 | Col4_L | Col4_R |
| 16 | GPIO13 | Col5_L | Col5_R |
| 17 | GPIO14 | Col6_L | Col6_R |
| 18 | GPIO15 | NC | Col7_R |
| 27 | GPIO16 | NC | Col8_R |
| 20 | XIN  | crystal | crystal |
| 21 | XOUT | crystal | crystal |
| 24 | SWCLK | SWCLK_L | SWCLK_R |
| 25 | SWD   | SWD_L | SWD_R |
| 26 | RUN   | RESET_L | RESET_R |
| 38 | GPIO26_ADC0 | (test/floating) | (test/floating) |
| 46 | USB_DM | via 22 Ω → L_DN | via 22 Ω → R_DN |
| 47 | USB_DP | via 22 Ω → L_DP | via 22 Ω → R_DP |
| 51–56 | QSPI | QSPI_*_L → U3 (W25Q128JVS) | QSPI_*_R → U5 |

Unused MCU pins on left: GP15, GP16, GP17–25, GP27–29.
Unused MCU pins on right: GP17–25, GP27–29.

## Power tree

```
USB-C J4 VBUS (host, left)  → SS24 D86 → +5V_LEFT  → AMS1117 U1 → +3.3V_Left  → MCU/Flash/Caps
USB-C J5 VBUS (split, left) → +5V_LEFT (no schottky on this side; intentional)
USB-C J6 VBUS (host, right) → SS24 D89 → +5V_RIGHT → AMS1117 U2 → +3.3V_Right → MCU/Flash/Caps
USB-C J7 VBUS (split, right)→ +5V_RIGHT
GND tied throughout
```

The schottky on the host VBUS isolates the host from back-feed via the split jack. The split jack VBUS sits on the post-schottky +5V net, which means a stock USB-C cable between the two halves will tie +5V_LEFT and +5V_RIGHT together. Only safe with one host connected at a time.

## Matrix

Per-key cell:
```
ROW(n)_X ── K(D) ── A(D) ── pin1(MX)──┐
                                       SWITCH
                              pin2(MX)──┘
                              pin2(MX) ── COL(m)_X
```
- Switch pad 1 = ROW-side (via diode anode), pad 2 = COL-side
- Diode 1N4148W: pin 1 = K (cathode) on ROW trace, pin 2 = A (anode) on switch pin 1
- Forward current flows COL → switch → diode A → diode K → ROW
- This is **COL2ROW** in QMK terminology (cols are output, drive scan, rows are input with pull-ups; or in QMK source, rows driven LOW, cols read with pull-ups — either convention with this orientation reads correctly)

## Inter-half UART (USB-C J5 ↔ J7)

| USB-C pin | Left J5 net | Right J7 net |
|---|---|---|
| A6 (D+) | SPLIT_TX (L_GP0) | SPLIT_RX (R_GP1) |
| B6 (D+) | SPLIT_TX | SPLIT_RX |
| A7 (D-) | SPLIT_RX (L_GP1) | SPLIT_TX (R_GP0) |
| B7 (D-) | SPLIT_RX | SPLIT_TX |
| A4/A9/B4/B9 (VBUS) | +5V_LEFT | +5V_RIGHT |
| GND | GND | GND |
| CC1 / CC2 / SBU | NC | NC |

Crossing is built into the connector wiring — TX on left D+ matches RX on right D+. **Stock USB-C cable carries the split link directly.**

## USB-C host (J4 left, J6 right)

| USB-C pin | Net |
|---|---|
| VBUS | VUSB_Left / VUSB_Right (pre-schottky) |
| GND, S1 | GND |
| CC1 | 5.1 kΩ → GND (R18 / R29) |
| CC2 | 5.1 kΩ → GND (R19 / R30) |
| D+ A6/B6 | L_DP / R_DP → ESD → 22 Ω → MCU USB_DP |
| D- A7/B7 | L_DN / R_DN → ESD → 22 Ω → MCU USB_DM |
| SBU | NC |

## BOOTSEL / RESET

- `Boot1 / Boot2` SPST: pin 1 → 1 kΩ (R20/R23) → QSPI_SS_*. Pin 2 → GND. Hold during power-on for USB MSD bootloader.
- `RST1 / RST2` SPST: pin 1 → RESET_*, pin 2 → GND.
- `R21 / R31` (10 kΩ): RESET_* → +3V3_* (RUN pull-up).

## Crystal (Y1 / Y2, 12 MHz, 4-pin)

| Pin | Net |
|---|---|
| 1 | XIN → MCU pin 20 |
| 3 | XOUT → MCU pin 21 |
| 2, 4 | GND tabs |

22 pF load caps (C44/C45 left, C46/C47 right) flank XIN/XOUT.

## QSPI Flash (W25Q128JVS, U3 left / U5 right)

| Flash pin | Function | RP2040 pin |
|---|---|---|
| 1 | /CS | 56 (QSPI_SS) |
| 2 | DO/IO1 | 55 (QSPI_SD1) |
| 3 | /WP/IO2 | 54 (QSPI_SD2) |
| 4 | GND | — |
| 5 | DI/IO0 | 53 (QSPI_SD0) |
| 6 | CLK | 52 (QSPI_SCLK) |
| 7 | /HOLD/IO3 | 51 (QSPI_SD3) |
| 8 | VCC | +3V3 (decoupled) |

## Components

| Block | Designators (L / R) |
|---|---|
| MCU | U4 / U6 |
| LDO 3.3 V | U1 / U2 |
| Flash | U3 / U5 |
| ESD | D85 / D90 (PRTR5V0U2X) |
| VBUS schottky | D86 / D89 (SS24) |
| USB-C host | J4 / J6 |
| USB-C split | J5 / J7 |
| Debug header | J1 / J2 |
| Crystal | Y1 / Y2 |
| Reset switch | RST1 / RST2 |
| Boot switch | Boot1 / Boot2 |
| RUN pull-up | R21 / R31 (10k) |
| BOOT series | R20 / R23 (1k) |
| Power LED | Test1+Pwr1 / Test2+Pwr2 |

## Design verification — done

- [x] Every IOVDD has its own 100 nF (15 caps on +3V3 per half)
- [x] VREG_VOUT has 1 µF + 100 nF
- [x] CC1/CC2 each 5.1 kΩ to GND (4 resistors per host jack)
- [x] BOOTSEL → QSPI_SS_N (with 1 kΩ series — non-standard but functional)
- [x] AMS1117 has 10 µF in + 10 µF out
- [x] All 86 switches have a matching diode
- [x] Inter-half D+/D- pre-crossed at jacks
- [x] VBUS schottky prevents host back-feed via split jack

## Verification — TODO before order

- [ ] Visual: stabilizer placement matches your keycap set
- [ ] Visual: confirm centerline mouse-bite tabs are placed where snap is desired
- [ ] DRC clean in KiCad
- [ ] Length-match USB D+/D- (90 Ω diff impedance recommended for full-speed)
- [ ] Confirm BOM xlsx LCSC part numbers are in stock at JLCPCB before submitting
