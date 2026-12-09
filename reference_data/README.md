# Reference data

The reference lists of the profiles (`**/src/main/resources/**/reference/*.ser.z`) are compiled from spreadsheets
with `ReferenceListCreator` of ilcd-validation (see "Reference lists" in the main README).

This folder holds only our own spreadsheet:

- `EPD_Reference_data.xlsx`: reference objects for the EPD profiles (compliance systems, LCIA methods, background
  databases, contacts)

The spreadsheets from the European Commission's Joint Research Centre (JRC) are not part of this repository. Download
them from the JRC instead.

## EF reference packages (JRC)

The characterisation factors and elementary flows of the EF profiles come from the `EF-LCIAMethod_CF(...)` spreadsheet
in the EF reference package of the respective version.

| Spreadsheet                      | Download                                                                                      |
|----------------------------------|-----------------------------------------------------------------------------------------------|
| `EF-LCIAMethod_CF(EF-v3.1)`      | [Reference package 3.1][ref-package] (the spreadsheet is also offered on its own, as `.ods`) |
| `EF-LCIAMethod_CF(EF-v4.0-BETA)` | not currently offered by the JRC, as far as we know                                           |
| `EF-LCIAMethod_CF(EF-v3.0)`      | not currently offered by the JRC, as far as we know                                           |
| `EF-LCIAMethod_CF(EF-v2.0)`      | not currently offered by the JRC, as far as we know                                           |
| `EF-LCIAMethod_CF(V1.8.9_ter)`   | not currently offered by the JRC, as far as we know                                           |

## ILCD reference elementary flows (JRC)

The ILCD profiles' elementary flows come from the JRC's ILCD reference elementary flows spreadsheets
(`ILCD-ref-ElemenFlows-August-2016*.xls`, `ILCD-ref-ElemenFlows-Feb_2017.xls`). The JRC no longer offers them on its
[developer tools page][developer-tools], as far as we know.

The JRC's download pages moved from eplca.jrc.ec.europa.eu to the Knowledge for Policy site. The links above were
checked in December 2026.

[ref-package]: https://knowledge-for-policy.ec.europa.eu/european-platform-life-cycle-assessment-eplca/life-cycle-data-network-lcdn/reference-package_en
[developer-tools]: https://knowledge-for-policy.ec.europa.eu/european-platform-life-cycle-assessment-eplca/topic/lcdn-developer-tools_en
