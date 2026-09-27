## 3.9.1

- Fix the EN15804+A1 indicator list: POCP was declared with the UUID of EP (f58827d0-b407-4ec6-be75-8b69efb98a0f)
  instead of 1e84a202-dae6-42aa-9e9d-71ea48b8be00, and the unit groups of GWP, ODP, EP and POCP held the
  indicator UUIDs instead of the unit group UUIDs.
- Fix the EN15804+A2 (EF 3.1) indicator list: HTP-c now has version 01.01.000 instead of its UUID, and HTP-nc
  now has its own UUID 7cfdcfcf-b222-4b26-888a-a55f9fbf7ac8 (version 01.00.000) instead of the one of HTP-c.
- This profile uses its own EN15804+A1 list only for the negative value check, so the POCP fix does not change any
  validation result here. The mandatory indicator checks come from EPD-1.2-EN15804, which fixes POCP in 3.4.0.


## 3.6.2

- Validation messages for missing C1-C4 now include the compliance system they are being checked against.


## 3.6.0

- Checks for negative values has been moved to this profile from the parent EN15804 one as they have been suspended there because they would sometimes cause false positives and need to be revised.


## 3.1.1

- Add expected indicator UUID to validation messages about missing indicators.


## 3.1.0

- Add output of specific EN15804 version to validation messages about missing modules/indicators.


## 1.11.1

- Adjust internal POM inheritance.


## 1.7.3

- Clarify validation message regarding discrete values for material properties (via EPD-1.2-Generic profile).


## 1.2.3

- Correct maxOccurs for common:reviewDetails in ProcessDataSet.xsd, was "1" and should be "100" as it can be present in


## 1.2.1

- do not falsely report incorrect unit UUIDs on invalid indicators (dependency update EN15804_A2) 


## 1.2.0

- initial version
