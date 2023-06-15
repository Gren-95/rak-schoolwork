# Testing Copper and Fiber

## Copper: what to test

| Test | What it includes | When |
|---|---|---|
| Permanent link | Patch panel to socket, no patch cables, up to 90 m | Right after the cable is installed |
| Channel | Everything between the two devices, up to 100 m | When the network is ready to use |

With a consolidation point, test the part from the panel to the point first, then the whole link.

## Copper: what the tester measures

| Value | Meaning | Usual cause of a fail |
|---|---|---|
| Wire map | Every wire is on the right pin | Wrong order, mixed T568A and T568B |
| Length | Based on the signal speed (NVP) | Wrong NVP set, cable too long |
| Insertion loss | How much signal is lost on the way | Too long, too warm, thin wire |
| Return loss | Signal reflected back | Kinks, coils, mixed components |
| NEXT, PS-NEXT | Crosstalk at the near end, from one pair or all pairs | Pairs untwisted too far |
| ACR-F, PS-ACR-F (older name ELFEXT) | Crosstalk at the far end, with cable loss taken into account | Pairs untwisted, tight ties |
| Propagation delay | Time the signal takes | Too long |
| Delay skew | Difference between the fastest and slowest pair | Bad cable |
| Alien crosstalk (ANEXT) | Noise from the cables next to it | Tight bundles of unshielded cable at 10 Gbit/s |

A cheap tester only shows the wire map. Certifying a cable needs a certification tester.

## Reading the result

- `PASS`: good.
- `PASS*`: passed, but closer to the limit than the tester can measure accurately. It counts as a pass.
- `FAIL` and `FAIL*`: both count as a fail.
- One failed value fails the whole link.

## Alien crosstalk

It matters from 10 Gbit/s up, where the frequency goes to 500 MHz. In the lab, one cable is tested with six others around it. In the field, only a sample is tested: the longest links and the ones in the fullest bundles.

Shielded cable almost removes the problem. With unshielded cable, keep bundles loose and leave space between patch panels.

## Copper: when a link fails

1. Is the tester set to the right standard and cable type?
2. Is the NVP right for this cable?
3. Has the tester been calibrated this year, and is its software up to date?
4. Are the test cables worn?
5. Are the wires in the right order, and untwisted no more than 13 mm?
6. Is the cable bent, squeezed, stepped on or tied too tightly?
7. Is there a power cable, UPS or fluorescent lamp close by?
8. Are all parts of the same category? The weakest one decides.

Keep one known good link that never moves. If the tester suddenly gives a different result on it, the tester is the problem.

## Fiber: clean first

Look at the connector end with a microscope, clean it, look again, and only then connect it. Use lint-free wipes with isopropyl alcohol, or a dry cleaning tool. A fingerprint is enough to fail a link.

## Fiber: loss budget

Work out the allowed loss before measuring. Without it, the reading means nothing.

| Part | Allowed loss |
|---|---|
| Connector pair | 0.75 dB |
| Splice | 0.3 dB |
| Multimode cable, 850 nm | 3.5 dB/km |
| Multimode cable, 1300 nm | 1.5 dB/km |
| OS1 single-mode cable | 1.0 dB/km |
| OS2 single-mode cable | 0.4 dB/km |

Example: 50 m of multimode at 850 nm with two connector pairs and one splice:

```text
2 x 0.75 + 0.3 + 0.05 x 3.5 = 1.975 dB
```

If the meter shows more than that, clean and check the link. The network standard has its own limit too, and the link has to fit within both.

Highest loss allowed for a whole channel:

| Class | Multimode 850 nm | Multimode 1300 nm | Single-mode |
|---|---|---|---|
| OF-300 | 2.55 dB | 1.95 dB | 1.80 dB |
| OF-500 | 3.25 dB | 2.25 dB | 2.00 dB |
| OF-2000 | 8.50 dB | 4.50 dB | 3.50 dB |

The number in the class is the length in metres that it supports.

## Fiber: measuring with a light source and power meter

1. Connect the source and meter with the reference cables and set that as zero.
2. Do not disconnect the cable from the light source after that.
3. Put the link between the reference cables and read the loss.
4. Measure in both directions and at both wavelengths: 850 and 1300 nm for multimode, 1310 and 1550 nm for single-mode.

The reference cables must be the same fiber type as the link. For multimode, wrap the launch cable around a mandrel, which removes light that would not travel far anyway:

| Fiber | Mandrel for 3 mm cable |
|---|---|
| 50/125 | 22 mm |
| 62.5/125 | 17 mm |

## Fiber: measuring with an OTDR

An OTDR sends pulses and shows what is reflected back, so it finds where a fault is. The power meter only says how much is lost in total.

- Use a launch fiber at the start and another one at the end, or the first and last connector cannot be measured. Multimode needs 200 to 500 m, single-mode 500 to 1000 m.
- A connector shows as a spike with a step down.
- A fusion splice or a bend shows as a step without a spike.
- The end of the fiber shows as a big spike, then noise.

## Fiber: too much light

Long-range single-mode modules can be too strong for a short link. The receiver then makes errors or gets damaged. Put an attenuator, such as 5 or 10 dB, in between.

## Why signals get weaker or blurred

- **Attenuation**: light is absorbed and scattered on the way.
- **Modal dispersion**: in multimode fiber the rays take paths of different lengths, so the pulse spreads out. This is why multimode is for short links.
- **Chromatic dispersion**: different wavelengths travel at different speeds.
- **Microbends**: small pinches and kinks let light escape.
- **Bad joints**: the ends are dirty, scratched or not in line.

---

Sources: R&M *Installation and Testing Guideline 5.2* (2011), Black Box *Guide to Structured Cabling* (2007) and *IT Infrastructure Guide* (2014). See [books](../books/readme.md).
