## 3.11.0

- Check that each material property is declared only once in a flow dataset, either as several PropertyDetails
  with the same name (case-insensitive) or as several PropertyData for the same PropertyDetails. Declarations that
  differ in value or unit are an error, identical ones a warning. Values are compared as numbers, units by their name,
  so the simple and the full MatML notation of the same unit are identical (via EPD-1.2-Generic profile).

## 3.10.0

- Keep the reference match pattern within the XPath operator limit imposed by FEATURE_SECURE_PROCESSING, so the
  profile compiles on recent JDKs without raising jdk.xml.xpathExprOpLimit (via EPD-1.2-Generic profile).
- Check that every amount typed as common:Real holds a parseable number: meanAmount, resultingAmount,
  minimumAmount and maximumAmount on exchanges, and meanAmount on LCIA results. Previously only the
  amount on the reference flow was checked. The numeric part of that reference flow check has been
  removed in favour of the general one, so its value is no longer reported twice, while the
  requirement that the reference product has an amount at all stays where it was (via EPD-1.2-Generic profile).
- Remove the duplicated presence check for the reference flow in section quantitative reference,
  which reported the same error twice (via EPD-1.2-Generic profile).
- Label the subtype check as "subtype of dataset" rather than "type of dataset" (via EPD-1.2-Generic profile).
- A mandatory module or indicator counts as declared only if its amount holds a value that parses as a number.
  Empty, whitespace-only and unparseable amounts (e.g. "ND") no longer satisfy it (via EPD-1.2-EN15804 profile).
- Fix the EN15804+A1 indicator list: POCP was declared with the UUID of EP (f58827d0-b407-4ec6-be75-8b69efb98a0f)
  instead of 1e84a202-dae6-42aa-9e9d-71ea48b8be00 (via EPD-1.2-EN15804 profile).
- Fix the EN15804+A2 (EF 3.1) indicator list: HTP-c now has version 01.01.000 instead of its UUID, and HTP-nc
  now has its own UUID 7cfdcfcf-b222-4b26-888a-a55f9fbf7ac8 (version 01.00.000) instead of the one of HTP-c (via EPD-1.2-EN15804 profile).
- Check negative values for EN15804+A2 (EF 3.0 and EF 3.1) against a matrix of which indicator / module
  combinations may be negative (agreed rules of 2025-04-30). A negative value in any other combination is a warning.
  The matrix covers modules A1-A3, A4, A5, B1, B6, C1-C4, A1-C4 and D, for the LCIA results (including the optional
  indicators) and for the indicators of resource use, waste categories and output flows. Modules A1, A2, A3, B2-B5,
  B7 and C1, C2, C3, C4 individually are not checked. Negative values are allowed (the same for EF 3.0 and EF 3.1):
  - in D for all indicators except CRU, MFR, MER, EEE and EET
  - in all modules for SQP
  - also in A1-A3 for GWP-biogenic
  - also in B1, C1-C4 and A1-C4 for GWP-fossil (e.g. carbonation of concrete in B1)
  - also in A1-A3, B1, C1-C4 and A1-C4 for GWP-total
  - also in A4, A5, B1 and C1-C4 for PERM, PERT, PENRM and PENRT
  - nowhere for CRU, MFR, MER, EEE and EET, where A1-A3 and D are not relevant and are not checked

  A total may be negative wherever one of its components may be: GWP-total (GWP-fossil + GWP-biogenic + GWP-luluc),
  PERT (PERE + PERM) and PENRT (PENRE + PENRM). If the total equals the sum of its components and these are declared,
  an implausible negative total implies a negative component, which is reported for that component. For GWP-total
  this deviates from the agreed rules, which allow negative values only in A1-A3 and D.

  Previously only the LCIA results in modules A1, A2, A3 and A1-A3 were checked, without the optional indicators.
  For EF 3.0, a negative POCP in A1-A3 was previously allowed and is now a warning.
  The check for EN15804+A1 is unchanged.
- Add sanity checks for material properties in flow datasets:
  - The material property 'conversion factor to 1 kg' is mandatory (warning) and must be a valid number (error). Its
    value is checked against the reference quantity, see the cross-checks below.
  - The mean value of the reference flow property must be a valid number (error).
  - If the reference flow property is 'Volume', a missing material property 'gross density' is now an error
    instead of a warning, as documented for version 1.0.29.
- Add cross-checks between a process and its product flow. The product flow is looked up by UUID and version among
  the datasets validated together with the process, or in its latest version there if the referenced version is not
  available (requires ilcd-validation 3.1.0 or later):
  - The reference quantity (Bezugsgröße) is the amount of the reference flow multiplied by the mean value of the
    reference flow property of the product flow. If it is neither 1 nor 1000, a warning is issued.
  - The material property 'conversion factor to 1 kg' of the product flow must be the mass in kg of the reference
    quantity (warning): the reference quantity itself if the reference flow property is 'Mass' (1 for 1 kg, 1000 for
    1000 kg), and the reference quantity multiplied by the material property 'gross density' for 'Volume',
    'grammage' for 'Area', 'linear density' for 'Length' and 'weight per piece' for 'Number of items' (e.g. 120 for
    10 m² at a grammage of 12 kg/m²). It is not checked for other reference flow properties, or if the material
    property it is compared with is missing or not a number.
  - The conversion factor is accepted if the expected value rounds to it at the number of decimals it is given with
    (e.g. 14 or 13.87 for a grammage of 13.8696), or if it is within 0.1 % of it. 0 is never accepted.
  - If GWP-biogenic (EN15804+A2, EF 3.0 or EF 3.1) in A1-A3, A1, A2 or A3 is a number other than 0, the product
    flow must declare the flow property 'Carbon content (biogenic)' (warning). EN 15804+A2, 7.2.4 allows omitting
    it if materials containing biogenic carbon make up less than 5 % of the mass of the product. Amounts that are
    not numbers, e.g. 'ND', don't count as non-zero.
  - The product flow must be available in at least one version (error), which it is not e.g. when a single process
    is validated.
  - With older versions of ilcd-validation, these cross-checks are skipped. Only the mean value of the reference flow
    property is checked for 1 or 1000 (warning), and the value of 'conversion factor to 1 kg' is checked with that
    mean value as the reference quantity.
- EPDs published on or after 2026-01-01 (publication date of EPD) must declare compliance with EN 15804+A2 (EF 3.1)
  (error). EPDs without a publication date are not checked.



## 3.9.0

- Add check for valid amount on results in process datasets (via EPD-1.2-Generic profile).


## 3.8.0

- Update ÖKOBAUDAT categories: add 1.3.22 Hanfsteine
- Update ÖKOBAUDAT categories: add 2.13.2 Hanfdämmmatten
- Update ÖKOBAUDAT categories: add 2.13.3 Hanfdämmplatten
- Update ÖKOBAUDAT categories: add 2.15.1 Schafwollvlies
- Update ÖKOBAUDAT categories: add 2.15.2 Schafwolldämmmatten


## 3.7.0

- Downgrade checks for missing C1-C4 and D to warnings (via EPD-1.2-15804 profile).
- Remove checks for negative values also for LCI indicators as they would sometimes cause false positives and need to be revised (via EPD-1.2-15804 profile).


## 3.6.7

- Add check for amount on reference flow(s) in process datasets (via EPD-1.2-Generic profile).


## 3.6.6

- Update ÖKOBAUDAT categories: add 1.3.21 Lehmplatten
- Update ÖKOBAUDAT categories: add missing flow categories 8.1.04, 8.1.05, 8.2.05 from previous update


## 3.6.5

- Add RMI/TMR total and subtotal indicators (via EPD-1.2-Generic profile).


## 3.6.4

- Add check for version number in flow datasets (via EPD-1.2-Generic profile).


## 3.6.3

- Update ÖKOBAUDAT categories: add 2.23.03 Strohfasern


## 3.6.1

- Fix checking for exactly one default scenario.


## 3.6.0

- Fix incomplete checking for C1-C4, now these are individually checked.
- Update reference data (MLC 2025.1).


## 3.5.0

- Update reference data (ecoinvent 3.11, EN 15804+A2 (EF3.1) compliance system, GWP-IOBC methods).


## 3.4.0

- Check against list of allowed EPD Program Operators.


## 3.3.0

- Require material property "weight per piece" for flow property "Number of items".
- Remove redundant OEKOBAUDAT category 10.1.08 "Tragende wärmedämmende Elemente"


## 3.2.0

- Rename OEKOBAUDAT category 2.25.01 to "Tragende Wärmedämmelemente".
- Add support for new material property "weight per piece".


## 3.1.0

- If for a product flow no material properties have been declared and the reference flow property is "number of items", emit a warning instead of an error.


## 3.0.2

- Fix issue with reference objects.


## 3.0.1

- Fix mandatory modules for EN15804+A1.
- Fix method UUIDs for EN15804+A1.


## 3.0.0

- Universal profile now includes EN15804+A1 and EN15804+A2 (EF 3.0/3.1).


## 2.0.0

- Support new EF 3.1 LCIA methods (with automatic differentiation between EF 3.0 and 3.1).


## 1.12.0

- Update ÖKOBAUDAT categories.


## 1.11.0

- Downgrade missing "reference to preceding dataset" from error to warning.


## 1.10.0

- Update ÖKOBAUDAT categories.


## 1.9.0

- Enforce declaration of correct category IDs.


## 1.8.1

- Update reference data.


## 1.8.0

- Enforce correct declaration of scenarios - no undeclared, no unreferenced
  scenarios; exactly one default scenario per group (via EPD-1.2-Generic profile).


## 1.7.2

- Update reference data.


## 1.7.1

- Update reference data.


## 1.7.0

- Enforce discrete values for material properties (via EPD-1.2-Generic profile).


## 1.6.0

- Update ÖKOBAUDAT categories.


## 1.5.0

- Update ÖKOBAUDAT categories.


## 1.4.0

- Update ÖKOBAUDAT categories.


## 1.3.0

- Check for valid reference flow property declarations in flow datasets (via EPD-1.2-Generic profile).
- Update ÖKOBAUDAT categories.


## 1.2.11

- Allow both full MatML unit and simplified syntax for material property units (via EPD-1.2-Generic profile).
- Update reference data.


## 1.2.10

- Fix for field which is mandatory in English: it is *technical purpose* (instead of
  *technology description*)-


## 1.2.8

- Update ÖKOBAUDAT categories.


## 1.2.7

- Add rules to check for material property value and correct unit (via EPD-1.2-Generic profile).


## 1.2.6

- Update reference data.


## 1.2.5

- allow negative values on GWP-total, GWP-b and POCP indicators


## 1.2.4

- add rules to enforce presence of *name* and *technology description* fields
  in English
- the following additional fields must be present:
    - *data set generator/modeller*
    - *Publisher of the data set*
    - *Publication date of EPD (non-generic data)*
    - *Issuer of the data set*
    - *Registration number (non-generic data)*
    - *Copyright*
    - *License type*
    - *Access and use restrictions*


## 1.2.2

- update ÖKOBAUDAT categories


## 1.2.0

- the following fields must be present:
	UUID
	name
	reference to reference flow (section quantitative reference)
	reference year
	data set valid until
	location
	technology description
	technical purpose
	reviewer name and institution
	dataset version
	date of last revision
	owner of dataset

- classification must comply with ÖKOBAUDAT categories

- type of dataset must be "EPD"
 
- subtype must be one of 'generic dataset','representative dataset','average dataset','specific dataset','template dataset'

- compliance to 15804 compliance system must be declared

- reference to dataset format: both 'ILCD format 1.1' and 'EPD Data Format Extensions 1.2' must be declared

- all mandatory EN15804+A2 indicators must be present

- module name must be one of A1|A2|A3|A4|A5|A1-A3|B1|B2|B3|B4|B5|B6|B7|C1|C2|C3|C4|D

- error if for a product flow no material properties have been declared
- warning if for a product flow the "gross density" material property has not been declared

- warning if any indicator value for modules A1,A2,A3,A1-A3 is negative except for GWP/POPC/CRU/MFR/MER/EEx

- error if classId attribute for category (e.g. "2.13.01") is not present

- check whether a valid reference flow property is present in the reference flow dataset

- error if not at least 3 category levels are present

- error when no background database has been declared (currently either generic GaBi or ecoinvent)

- if reference flow property is "Area": require material properties "grammage" and "layer thickness" (error)
- if reference flow property is "Volume": require material property "gross density" (error)
- if reference flow property is "Length": require material property "linear density" (error)
- if reference flow property is something else: require material property "gross density" (warning)

- warning if referenceToPrecedingDataset is missing
