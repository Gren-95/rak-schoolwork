# Fire Ratings of Cables

Cables run through the whole building, so in a fire they can carry flames and smoke with them. The jacket has to suit the place, and the rules depend on the country. Local rules always come first.

## Europe: CPR classes

Cables fixed permanently in a building need a class under the Construction Products Regulation (EU 305/2011) and the standard EN 50575. The class is printed on the packaging, for example `B2ca-s1a,d1,a1`.

| Class | Flame spread | Total heat | Peak heat | FIGRA | In practice |
|---|---|---|---|---|---|
| Aca | does not burn | | | | Not possible for normal data cable |
| B1ca | 1.75 m | 10 MJ | 20 kW | 120 W/s | Rare for data cable |
| B2ca | 1.5 m | 15 MJ | 30 kW | 150 W/s | High risk: hospitals, escape routes, some data centers |
| Cca | 2.0 m | 30 MJ | 60 kW | 300 W/s | Common choice for public buildings and data centers |
| Dca | | 70 MJ | 400 kW | 1300 W/s | Ordinary buildings |
| Eca | small flame test only | | | | Lowest useful class |
| Fca | | | | | Failed or not tested |

All numbers are upper limits. FIGRA says how fast the fire grows.

The extra letters:

| Mark | Meaning | Best | Worst |
|---|---|---|---|
| s | Smoke | s1a, s1b, s1 | s3 |
| d | Burning drops | d0: none | d2 |
| a | Acid gases | a1 | a3 |

`d1` means that no burning drop lasts longer than 10 seconds.

Each country decides which class is needed where, and the building's owner is responsible for having the right one.

## USA: plenum and riser

| Place | Fiber | Copper | Test |
|---|---|---|---|
| Plenum: space where the building's air moves, often above the ceiling | OFNP | CMP | NFPA 262 |
| Riser: vertical shaft between floors | OFNR | CMR | UL 1666 |

Plenum cable may be used in a riser, but not the other way round.

## The difference

The US rules mostly look at how little the cable burns. The European ones also look at smoke, drops and acid gases. A cable that is good in one system may not pass in the other, so one cable seldom has both plenum and a high CPR class.

## Checklist

- Ask which class the building needs before ordering cable.
- Check the class on the drum or box, not only in the shop.
- Seal holes in walls and floors with fire stopping after pulling the cable.
- Remove old cable that is no longer used. It is extra fuel.
- Patch cables are not fixed to the building, so CPR does not cover them. LSZH is still the better choice.

---

Sources: *Fire-rated cabling in data centers* and Black Box guides, see [books](../books/readme.md). The article gives different flame spread limits for B2ca and Cca. The ones here follow EN 13501-6, checked against [Lapp's CPR page](https://products.lappgroup.com/online-catalogue/characteristics-and-technologies/certifications-and-standards/cpr.html).
