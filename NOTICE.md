# Third-party notices

Copyright (c) 2020-2026 ok\*worx

The validation profiles in this repository are licensed under the GNU Lesser General Public License, version 3
(see `COPYING.LESSER` and `COPYING`), except for the third-party material listed below, which keeps its own copyright
and terms. The LGPL does not apply to it.

## ILCD format (European Commission, JRC)

- **Where:** `**/src/main/resources/eu/europa/ec/jrc/lca/ilcd/schemas/` (`ILCD_*.xsd`) and the stylesheets in
  `**/src/main/resources/eu/europa/ec/jrc/lca/ilcd/stylesheets/` and `.../tools/stylesheets/` that come from the ILCD
  format package
- **Origin:** ILCD data format, European Commission, Joint Research Centre (JRC), European Platform on Life Cycle
  Assessment, <https://eplca.jrc.ec.europa.eu/>
- **Copyright:** "Copyright (c) 1995-2009, European Commission. All rights reserved."
- **Terms:** distributed freely by the JRC as part of the ILCD format

## ILCD+EPD format extensions

- **Where:** `**/src/main/resources/edu/kit/iai/lca/epd/schemas/` (`EPD_DataSet.xsd`, `EPD_Extensions*.xsd`)
- **Origin:** ILCD+EPD data format, Karlsruhe Institute of Technology (KIT), Institute for Applied Computer Science
  (IAI), and the InData network, <http://www.indata.network>
- **Copyright:** the files include portions of the ILCD format, "Copyright (C) 2009, European Commission. All Rights
  Reserved."

## MatML 3.1 schema

- **Where:** `**/schemas/ext/matml31.xsd`
- **Origin:** MatML Coordinating Committee, <http://www.matml.org>
- **Terms:** public domain ("The MatML schema is not subject to copyright in the United States and is in the public
  domain.")

## XML namespace schema

- **Where:** `**/schemas/ext/xml.xsd`
- **Origin:** World Wide Web Consortium (W3C), <https://www.w3.org/2001/xml.xsd>
- **Terms:** W3C Software and Document License

## Reference data

- **Where:** the reference lists (`**/src/main/resources/**/reference/*.ser.z`) and `reference_data/EPD_Reference_data.xlsx`
- **Origin:**
  - EF and ILCD elementary flows and characterisation factors, compiled from the JRC spreadsheets
    (`EF-LCIAMethod_CF(*)`, `ILCD-ref-ElemenFlows-*`; not part of this repository, see `reference_data/README.md`):
    European Commission, JRC, Environmental Footprint reference packages,
    <https://knowledge-for-policy.ec.europa.eu/european-platform-life-cycle-assessment-eplca/life-cycle-data-network-lcdn/reference-package_en>
  - EPD reference objects (`EPD_Reference_data.xlsx`): UUIDs and names of reference datasets (compliance systems,
    LCIA methods, background databases, contacts) as published by their owners
- **Terms:** EF reference package conditions of use
