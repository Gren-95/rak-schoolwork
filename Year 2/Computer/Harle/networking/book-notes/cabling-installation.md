# Cabling: Lengths, Bends and Distances

Numbers and rules for planning and pulling cable. The cable maker's data sheet always wins over these.

## Lengths

| Part | Limit |
|---|---|
| Whole channel, device to device | 100 m |
| Permanent link, patch panel to wall socket | 90 m |
| One patch cable | 5 m |
| All patch cables in a channel together | 10 m |
| Patch panel to consolidation point | at least 15 m |
| Consolidation point to socket | at least 5 m |
| Work area cable from a multi-user outlet (MUTOA) | 20 to 22 m, and only with a shorter permanent link |

A consolidation point or a MUTOA serves at most 12 work areas, and only one consolidation point is allowed per run. A MUTOA goes on a wall, column or fixed furniture, never in the ceiling.

### Longer patch cables mean a shorter fixed link

Stranded patch cable loses about 1.5 times more signal per metre than solid cable. For open offices with 24 AWG cable:

| Fixed cable | Work area cable | All flexible cable together |
|---|---|---|
| 90 m | 5 m | 10 m |
| 85 m | 9 m | 14 m |
| 80 m | 13 m | 18 m |
| 75 m | 17 m | 22 m |
| 70 m | 22 m | 27 m |

For a simple link (patch panel to socket, no consolidation point), where `F` is the total length of the patch cables:

- Class D (Cat 5e): `H = 109 - F x 1.5`
- Class E and EA (Cat 6, 6A): `H = 104 - F x 1.5`

The result can never be more than 90 m.

### Heat shortens the link too

Above 20 °C, take off this much for every degree:

| Cable | Shorten by |
|---|---|
| Shielded | 0.2 % |
| Unshielded, 20 to 40 °C | 0.4 % |
| Unshielded, 40 to 60 °C | 0.6 % |

Example: Cat 6 U/UTP with 10 m of patch cables gives `104 - 15 = 89 m`. In a 35 °C ceiling that is 15 degrees too warm, so 6 % less: about 83 m.

Thin AWG 26 cable takes 25 to 30 % less space, but only allows a 55 m permanent link and a 65 m channel.

## Bend radius

| Cable | While pulling | Installed |
|---|---|---|
| Unshielded twisted pair | 8 x diameter | 4 x diameter |
| Shielded twisted pair | 8 x diameter | 8 x diameter to be safe |
| Multi-pair backbone | data sheet | 10 x diameter |
| Fiber | 20 x diameter | 10 x diameter, or the data sheet |

As a rule of thumb, 50 to 60 mm is fine for installed Cat 6 and 6A.

## Pulling

- Maximum pull is about 100 N (10 kg) for twisted pair. Once installed, there should be no tension at all.
- In a vertical shaft, lower the cable from the top instead of pulling it up.
- Turn the reel. Do not pull loops over its side, because that twists the cable.
- Pull straight from the reel. Do not lay cable out on the floor where people step on it.
- Round off sharp edges first, and use pulleys or an extra person at corners.
- Use a pulling sock, and tape the end to it.
- Let cable from a cold van or store warm up before unrolling it.
- If the end has been in water, cut off at least 0.5 m.
- Pull twisted pair once only. It is not made to be pulled out and used again.

## Fixing

- Use hook-and-loop straps, not zip ties. You should still be able to turn the strap by hand.
- On vertical runs, hold the cable at least every 600 mm.
- Keep bundles small and loose. Tight bundles of unshielded cable cause alien crosstalk.
- Fill pipes and ducts to 40 % at most.
- A pipe should have no more than two 90° bends between pulling points and be no longer than 30 m.
- Never lay cable directly on ceiling tiles.
- Leave about 30 cm of spare cable behind each socket. At the rack, leave enough to swing the panel open, but no big coils.
- Connect metal trays and ducts to ground.
- Keep hot air guns and gas burners away from data cable.

## Distance from power cables

EN 50174-2 gives the distance as `A = S x P`.

**S** depends on the data cable and on what lies between it and the power cable:

| Data cable | Nothing | Open metal mesh | Perforated tray | Solid metal |
|---|---|---|---|---|
| Cat 7 shielded (class d) | 10 mm | 8 mm | 5 mm | 0 mm |
| Cat 5 and 6 shielded (class c) | 50 mm | 38 mm | 25 mm | 0 mm |
| Cat 5 and 6 unshielded (class b) | 100 mm | 75 mm | 50 mm | 0 mm |
| Unknown or worse (class a) | 300 mm | 225 mm | 150 mm | 0 mm |

**P** depends on the number of 230 V, 20 A single-phase circuits:

| Circuits | P |
|---|---|
| 1 to 3 | 0.2 |
| 4 to 6 | 0.4 |
| 7 to 9 | 0.6 |
| 10 to 12 | 0.8 |
| 13 to 15 | 1 |
| 16 to 30 | 2 |
| 31 to 45 | 3 |
| 46 to 60 | 4 |
| 61 to 75 | 5 |
| More than 75 | 6 |

A three-phase cable counts as three circuits, and every 20 A counts as one.

Example: unshielded Cat 6 in a mesh tray next to 8 circuits is `75 x 0.6 = 45 mm`.

Other sources of interference:

| Source | Distance |
|---|---|
| Fluorescent, neon and discharge lamps | 130 mm |
| Arc welders | 800 mm |
| Induction heaters | 1000 mm |
| Electrical panel to network cabinet | 1 m |

If a data cable has to cross a power cable, cross at a right angle. Fiber does not pick up interference, so it needs no distance.

## Grounding

- Shielding only works if every part is shielded and the rack is grounded.
- Older telephone systems used one central ground point (star). For fast data, connect everything metal in the building together in a mesh.
- Use wide, short straps. High frequencies travel on the surface.
- If the building has no full mesh, connect the raised floor or metal trays into a small local one.

## Fiber safety

- Never look into a fiber. The light is invisible and does not hurt, but it can damage the eye.
- Collect cut fiber pieces in a closed container. They are sharp and almost impossible to find in skin or carpet.
- No food or drink where fiber is being cut.
- Do not splice where gas can collect, such as a manhole. The splicer makes a spark.
- Cleaning alcohol burns easily, so air the room.
- Laser classes from safe to dangerous: 1, 1M, 2, 2M, 3R, 3B, 4.

## Labels and records

- Give every cable, socket, panel port and room its own code, and print the labels.
- Put the same code and color on both ends.
- Keep a list that says where each cable goes, its length and its test result.

---

Sources: R&M *Installation and Testing Guideline 5.2* (2011) and Black Box *Guide to Structured Cabling* (2007). See [books](../books/readme.md). Newer editions of the standards exist, so check them before real work.
