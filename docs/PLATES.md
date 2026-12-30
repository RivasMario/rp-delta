# Plate layouts — rev-A vs rev-B

**Plates are NOT cross-compatible between rev-A and rev-B.** The board outline and mounting-hole pattern are the same, so case bottom + middle layers carry over — only the **switch plate** has to be re-cut per rev. Even the left halves differ (rev-A has 5 F-keys on the left, rev-B has 7; rev-A has B1/B2 snap-off tabs, rev-B has none; rev-A row 5 has `Space(3u)`, rev-B has `Space(2u) + 1 mod`).

Each cell below = 1u square (`[ Esc ]` = 1u, `[  Tab(1.5u)  ]` = 1.5u, etc.). Ordering reflects matrix population in `firmware/rev_{a,b}/keyboard.json`. Drawings are layout-accurate but not pixel-aligned across rows — fractional widths visibly drift; that's expected.

---

## rev-A — LEFT half

35 keys (incl. 1× snap-off `B1` tab on the inner edge of row 4).

```
row 0:  [ Esc ]       [ F1 ][ F2 ][ F3 ][ F4 ]
row 1:  [  ~  ][ 1 ][ 2 ][ 3 ][ 4 ][ 5 ][ 6 ]
row 2:  [   Tab(1.5u)  ][ Q ][ W ][ E ][ R ][ T ]
row 3:  [    Caps(1.75u)  ][ A ][ S ][ D ][ F ][ G ]
row 4:  [     LShift(2.25u)    ][ Z ][ X ][ C ][ V ][ B ][ B1✂ ]
row 5:  [ Ctrl(1.25u) ][ Win(1.25u) ][ Alt(1.25u) ][         Space(3u)        ]
```

`B1✂` = snap-off tab on the inner edge. Snap it off for a clean inner edge, or populate the hotswap socket for an extra mappable thumb key.

## rev-A — RIGHT half

50 keys (incl. 1× snap-off `B2` tab on the inner edge of row 4).

```
row 0:  [ F5 ][ F6 ][ F7 ][ F8 ][ F9 ][F10][F11][F12][Del]
row 1:  [ 7 ][ 8 ][ 9 ][ 0 ][ - ][ = ][   Bspc(2u)  ][Home]
row 2:  [ Y ][ U ][ I ][ O ][ P ][ [ ][ ] ][   \(1.5u)  ][PgUp]
row 3:  [ H ][ J ][ K ][ L ][ ; ][ ' ][    Enter(2.25u)    ][PgDn]
row 4:  [ B2✂ ][ N ][ M ][ , ][ . ][ / ][   RShift(1.75u)   ][Up ][End]
row 5:  [          Space(3u)         ][Alt][Fn ][Ctl][Lft][Dn ][Rt ]
```

---

## rev-B — LEFT half

37 keys, **no snap-off tabs**.

```
row 0:  [ Esc ]       [ F1 ][ F2 ][ F3 ][ F4 ][ F5 ][ F6 ]    ← F5/F6 live on LEFT in rev-B
row 1:  [  ~  ][ 1 ][ 2 ][ 3 ][ 4 ][ 5 ][ 6 ]
row 2:  [   Tab(1.5u)  ][ Q ][ W ][ E ][ R ][ T ]
row 3:  [    Caps(1.75u)  ][ A ][ S ][ D ][ F ][ G ]
row 4:  [     LShift(2.25u)    ][ Z ][ X ][ C ][ V ][ B ]     ← no B1 in rev-B
row 5:  [ Ctrl(1.25u) ][ Win(1.25u) ][ Alt(1.25u) ][ Space(2u) ][ Mod ]
```

The lone `Mod` slot at the right end of row 5 is the silkscreen-`Code` placeholder — assign whatever you want in the keymap. Note `Space(2u)` instead of rev-A's `Space(3u)`.

## rev-B — RIGHT half

49 keys, **no snap-off tabs**, with an extra **numpad-style right-edge column**.

```
row 0:  [ F7 ][ F8 ][ F9 ][F10 ][F11 ][F12 ][PrSc][Del ][Home]
row 1:  [ 7 ][ 8 ][ 9 ][ 0 ][ - ][ = ][   Bspc(2u)  ][NumLk]    ← NumLk at right edge
row 2:  [ Y ][ U ][ I ][ O ][ P ][ [ ][ ] ][   \(1.5u)  ][7/Hom]   ← numpad overlay
row 3:  [ H ][ J ][ K ][ L ][ ; ][ ' ][    Enter(2.25u)    ][4/Lft]   ← numpad overlay
row 4:  [ N ][ M ][ , ][ . ][ / ][ RShift(1.75u) ][Up ][1/End]   ← narrow RShift, extra 1/End col
row 5:  [    RShift(2.75u)    ][Mod][Mod][ Mod ][Lft][Dn ][Rt ]
```

Where rev-A's right-half row 4 is `... / RShift(1.75u) Up End` (3 keys at right edge), rev-B's row 4 is `... / RShift(1.75u) Up 1/End` — same 3 visual slots, but rev-B routes a numpad-style column (`Home/Left/End` on rows 2/3/4) at the same physical right edge instead of `PgUp/PgDn/End`. Bottom row 5 right cluster: silkscreen `Shift · code · Code · RAlt` are all generic placeholder mod slots.

---

## Compatibility table

| Layer | rev-A ↔ rev-B compatible? | Notes |
|---|---|---|
| Board outline | ✅ same | `Edge_Cuts.gm1` byte-identical between revs |
| Mounting holes | ✅ same | 11× M2 2.2mm, identical positions |
| Bottom case layer | ✅ same | references outline + holes only |
| Middle case layers | ✅ same | clearance follows outline, not switches |
| **Switch plate (left)** | ❌ different | rev-B left has 7 F-keys (vs 5), no B1 snap-off, `Space(2u)+Mod` (vs `Space(3u)`) |
| **Switch plate (right)** | ❌ different | rev-B right has narrow RShift, extra `1/End` column, no B2 snap-off, different row 5 mod cluster |
| Stabilizer cutouts | ⚠ mostly same | shared: `Bspc(2u)`, `Enter(2.25u)`, `LShift(2.25u)`. Differ: rev-A has 2× `Space(3u)` stabs, rev-B has 1× `Space(2u)` stab + 1× `RShift(2.75u)` stab |

If you order both PCBs, you need **two plate sets** — one per rev. Plates for the original DeltaSplit75 do not fit either revision.
