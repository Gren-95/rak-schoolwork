# Formulas

The formulas behind the pictures in this folder. Row numbers are examples: the same formula repeats down the column.

## Floor plan and cable lengths

| What | Formula |
|---|---|
| Building length and width (m) | `=18.5*2.2` and `=9*2.2` |
| Cable ladder (m) | `=3.5*2.2+3*2.2+12*2.2+3*2.2+3*2.2` |
| Cable length for one workplace | `=SUM(R20:X20)`: segments S6 to S1 plus 2 m spare |
| Total for all workplaces | `=SUM(Y21:Y54)` |
| Total with 2 outlets each | `=Y56*2` |

The total starts at row 21, so it leaves out the first workplace, `Wc_wifi` (48.9 m). With it the totals are 1349.1 m and 2698.2 m, not 1300.2 m and 2600.4 m.

## Cabling and devices

| What | Formula | Result |
|---|---|---|
| Cable code, v1 | `=CONCATENATE(H3:H3,"-",E3)` | A318_SK/P1-PP1/P1 |
| Connection point, v2 and v3 | `=CONCAT(B3," - ",C3)` | R1 - Fa0/0 |
| Cable code, v3 | `=CONCATENATE(I3," : ",E3)` | CSW_11 - Gig0/26 : R1 - Fa0/0 |
| Config backup folder | `=CONCAT("\Konf_bu\",A2)` | \Konf_bu\R1 |

## Wildcard mask calculator

Finds one wildcard mask that covers a range of subnets. Each octet is worked out bit by bit.

| Step | Formula (first octet) |
|---|---|
| 1. Octet to 8 binary digits | `=TEXT(DEC2BIN(B3),"00000000")` |
| 2. Split into bits | `=MID($C$3,1,1)` |
| 3. Mark bits that differ between low and high | `=IF(F3=F4,0,1)` |
| 4. Set every bit after the first difference to 1 | `=IF(G6=1,1,IF(H3=H4,0,1))` |
| 5. Wildcard mask in decimal | `=1*M6+2*L6+4*K6+8*J6+16*I6+32*H6+64*G6+128*F6` |
| 6. Invert the mask | `=IF(F6=0,1,0)` |
| 7. Low subnet AND inverted mask | `=BITAND(F3,F8)` |
| 8. Network address in decimal | `=1*M9+2*L9+4*K9+8*J9+16*I9+32*H9+64*G9+128*F9` |
| 9. Access list line | `=CONCATENATE(F10,".",S10,".",AF10,".",AS10," ",F7,".",S7,".",AF7,".",AS7)` |

Example: 10.1.128.0 to 10.1.131.0 gives `access-list 1 permit 10.1.128.0 0.0.3.255`.

The original sheet has a mistake in step 4, in the second octet only: `T6` looks at `S5` but should look at `S6`. The mask can come out wrong when the first octets of the two addresses differ.

## Network sheets template

| Sheet | What | Formula |
|---|---|---|
| Devices | Management link | `=CONCATENATE("ssh://",C12)` |
| Cable mapping | Interface command | `=CONCATENATE("interface ",C11)` |
| Cable mapping | Description command | `=IF(ISBLANK(G11)," description UNUSED. SHUTDOWN.",CONCATENATE(" description Link to ",G11,":",H11,IF(ISBLANK(I11),"",CONCATENATE(" (",I11,")")),IF(ISBLANK(J11),"",CONCATENATE(" (",J11,")"))))` |
| Cable mapping | Port on or off | `=IF(ISBLANK(G11)," shutdown"," no shutdown")` |
| IPv4 blocks | Subnet mask from prefix length | `=VLOOKUP(B11,Resources!$A$12:$B$44,2,FALSE)` |
| IPv4 blocks | Address with prefix | `=IF(ISBLANK(A11),"0.0.0.0/0",CONCATENATE(A11,"/",B11))` |
| IPv4 usage | Device name | `='Network Devices'!$A$12` |
| IPv4 usage | Shared gateway (HSRP) | `=CONCATENATE("HSRP VIP (",'Network Devices'!$A$12," & ",'Network Devices'!$A$13,")")` |
