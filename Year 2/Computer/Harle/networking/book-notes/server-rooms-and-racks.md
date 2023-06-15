# Server Rooms, Racks, Cooling and Power

## The rooms

| Room | What is in it |
|---|---|
| Entrance facility | Where the provider's cable comes into the building |
| Equipment room | Servers, core switches, telephone system |
| Telecommunications room | Patch panels and switches for one floor |
| Work area | Socket, patch cable, computer |

### Telecommunications room

- At least one on every floor, near the middle and right above the one below.
- Add another if the floor is larger than 1000 m² or a cable would be longer than 90 m.
- No false ceiling, light walls, and at least 500 lux of light.
- A door at least 0.9 m wide and 2 m high, with a lock.
- At least two power sockets on separate circuits.
- Cooling all day, every day, not only in office hours.
- Do not share it with electrical panels, and keep water pipes out.

| Floor area | Room size |
|---|---|
| 500 m² | 3 x 2.2 m |
| 800 m² | 3 x 2.8 m |
| 1000 m² | 3 x 3.4 m |

### Equipment room

- At least 14 m², or 0.07 m² for every 10 m² of office space.
- Ceiling at least 2.4 m, no false ceiling.
- Not below water level, and away from machines and strong electrical equipment.
- A double door without a middle post, so that racks fit through.
- UPS and backup power.

## Backbone

- Build it as a star, with no more than two levels of cross-connects.
- For important systems, run a second backbone by another route, not in the same pipe.
- Never use a lift shaft for cables.
- Between buildings use fiber. It does not carry lightning surges or ground loops.

## Data center

TIA-942 splits a data center into areas: the entrance room, the main distribution area (core), horizontal distribution areas (switches) and equipment distribution areas (server racks).

| Tier | Availability | Downtime in a year | Power and cooling |
|---|---|---|---|
| 1 | 99.671 % | 28.8 h | One path, no spare parts |
| 2 | 99.741 % | 22 h | One path, with spares (N+1) |
| 3 | 99.982 % | 1.6 h | Several paths, can be serviced while running |
| 4 | 99.995 % | 0.4 h | Survives any single fault, 2(N+1) |

N is what the room needs to run. N+1 is that plus one spare.

Leave at least 1 m in front of the racks (better 1.2 m) and 0.6 m behind (better 1 m). Keep power and data in separate trays.

## Cooling

Almost all the power used by a server turns into heat, so cooling has to match the power.

| From | To | Multiply by |
|---|---|---|
| kW | BTU/h | 3412 |
| kW | tons of cooling | 0.2843 |
| Tons of cooling | kW | 3.517 |

Example: a rack that uses 5 kW needs about 17 000 BTU/h of cooling.

The air going into the servers should be 18 to 27 °C (ASHRAE's recommendation). Setting the room much colder than that wastes money.

### Hot and cold aisles

Place racks front to front and back to back. Cold air goes to the aisle in front, and hot air leaves from the aisle behind. The point is that they never mix.

| Method | Good for | Weak side |
|---|---|---|
| Room cooling with hot and cold aisles | Up to 5 kW per rack | Wasteful, hard to extend |
| The same, with doors or curtains closing an aisle | Improving an existing room cheaply | Lights and fire detection may need changes |
| Coolers between the racks | 17 to 30 kW per cooler, hot spots | Needs chilled water or outdoor units |
| Liquid cooling at the rack | Very full racks | High price at the start |

Simple things that help:

- Cover empty rack units with blanking panels.
- Seal cable holes in the floor and rack.
- Keep cables out of the way of the air.
- Use mesh doors that are at least 63 % open.

## Racks

- One rack unit (1U) is 44.45 mm. A full-size cabinet is about 2 m and 42U.
- The rails are 19 inches apart. Square holes with M6 cage nuts are the usual type.
- Servers need a depth of 1000 mm or more. Measure the deepest device and add room for its cables.

| Choose | When |
|---|---|
| Cabinet with doors | Heavy servers, dust, or anyone can walk in |
| Open rack with 4 posts | Servers in a locked room |
| Open rack with 2 posts | Patch panels and switches only |
| Wall cabinet | A few devices, no floor space. Check that the wall can hold it |

- Put the UPS and other heavy things at the bottom.
- Vertical power strips do not use rack units.
- Leave free space. Something always gets added.

### Dust and water: IP code

The first number is for dust and objects, the second for water.

| Code | Protects from |
|---|---|
| IP20 | Fingers, no water protection. Normal indoor equipment |
| IP52 | Most dust, dripping water |
| IP66 | All dust, strong water jets |
| IP67 | All dust, 30 minutes in up to 1 m of water |

## Power over Ethernet

| Standard | Name | From the switch | At the device | Pairs used |
|---|---|---|---|---|
| 802.3af | PoE | 15.4 W | 12.95 W | 2 |
| 802.3at | PoE+ | 30 W | 25.5 W | 2 |
| 802.3bt Type 3 | PoE++ | 60 W | 51 W | 4 |
| 802.3bt Type 4 | PoE++ | 90 W | 71.3 W | 4 |

- The switch checks what the device needs before it turns the power on. Passive PoE does not check and can break a device.
- An injector adds PoE to one cable without a new switch.
- With the switch on a UPS, phones and access points keep working in a power cut.
- Check the switch's total power budget, not only the power per port.
- Full bundles of PoE cable get warm, which shortens the allowed length.

## Surges and ground loops

- A surge can come in by any copper cable, not only the power cable.
- A surge protector on a data line does nothing unless its ground wire is connected.
- A lower clamping voltage means better protection.
- Protectors wear out. After a big surge, replace them.

| Part | Speed | Handles |
|---|---|---|
| Avalanche diode | Fastest | Small surges |
| Varistor (MOV) | Fast | Medium surges |
| Gas tube | Slow | Lightning, at the building entrance |

Good protectors combine a slow, strong part with a fast, weak one.

A ground loop appears when copper joins two devices with different grounds, usually in two buildings. The signs are odd errors and parts that keep failing. Fiber between the buildings solves it.

## Monitoring the room

Measure temperature, humidity, water leaks, smoke, door openings and power. Send alerts by e-mail, SMS or SNMP. Put the temperature sensor at the front of the rack, near the top, where it gets warm first.

---

Sources: Black Box *Guide to Structured Cabling* (2007) and *IT Infrastructure Guide* (2014), see [books](../books/readme.md). The 802.3bt rows are newer than the books and come from the [Ethernet Alliance overview](https://ethernetalliance.org/wp-content/uploads/2019/12/WP_EA_Overview8023bt_V2p1_FINAL.pdf).
