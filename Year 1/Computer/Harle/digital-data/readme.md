# Digital Data

How computers measure and store data.

## Units

- [Digital units and data speeds](units/digital-units.pdf): slides on bits, bytes, prefixes and conversions
- [Unit conversions](units/unit-conversions.pdf): solved exercise
- [Phone data usage](units/phone-data-usage.pdf): how much mobile data each app uses in a month

Key points:

- 1 byte = 8 bits. A small `b` means bits and a capital `B` means bytes.
- File sizes usually count in steps of 1024, data speeds in steps of 1000.
- To turn Mbit/s into MB/s, divide by 8.

## File sizes

[Text files of different sizes](file-sizes/text-files-of-different-sizes.pdf) shows the result of the exercise. The files are in `file-sizes/samples`:

| Size of the text file | Text | Word |
| --- | --- | --- |
| 512 bytes | [`a-512-bytes.txt`](file-sizes/samples/a-512-bytes.txt) | [`a-512-bytes.docx`](file-sizes/samples/a-512-bytes.docx) |
| 1 kB | [`b-1-kb.txt`](file-sizes/samples/b-1-kb.txt) | [`b-1-kb.docx`](file-sizes/samples/b-1-kb.docx) |
| 512 kB | [`c-512-kb.txt`](file-sizes/samples/c-512-kb.txt) | [`c-512-kb.docx`](file-sizes/samples/c-512-kb.docx) |
| 1 MB | [`d-1-mb.txt`](file-sizes/samples/d-1-mb.txt) | [`d-1-mb.docx`](file-sizes/samples/d-1-mb.docx) |

A text file is exactly as large as its text. A Word file is a compressed package: the smallest one takes about 11 kB for 512 bytes of text, but the 1 MB text shrinks to 23 kB because it repeats.

## Text encoding

- [Exercises and answers](text-encoding/encoding-exercises.pdf)
- [Page with a charset](text-encoding/page-with-charset.html) and [page without one](text-encoding/page-without-charset.html): open both in a browser and compare õ, ä, ö and ü
- [100 m results as text](text-encoding/100m-results.txt) and [the same data in Excel](text-encoding/100m-results.xlsx)

ASCII has no Estonian letters, UTF-8 has all of them. The broken letters in the 100 m results are part of the exercise.
