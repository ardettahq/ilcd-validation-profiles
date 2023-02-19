## 3.3.0

- Only a single reference flow is allowed to be declared as per EF modelling requirements.


## 3.2.3

- Roll back requirement "DQR numerical value must match the textual value" due to ambiguous definitions in published documents.


## 3.2.2

- DQR numerical value must be declared.


## 3.2.0

- Check declaration of LCIA results for the default mandatory EF 3.0 LCIA methods as per the EF Data Guide (5.2.16). 
- Required fields will now be checked whether they actually contain any non-empty text.
- DQR must be present on each 3rd party, independent external review or independent review panel.
- DQR numerical value must match the textual value.


## 3.1.2

- Name of process category with ID "3.7" is now "Systems"/"Textiles, furnitures and other interiors" (before: "furniture" without the trailing s).
- The presence of compliance declarations is checked according to the rules described in the "Guide for EF compliant data sets v2.0".


## 3.1.1

- Add checks for file names of external files - allowed characters are 
  a-z A-Z 0-9 . - _ , ( ) and spaces.


## 3.1.0

- add checks for eILCD (lifeCycleModel datasets):
  - multiplication factor must be present
  - parameter syntax:
    - Parameter names may be up to 15 characters long.
    - Parameter names shall only contain alphabetic characters, digits, underscores and dashes (no spaces or other special characters are allowed).
    - Parameter names shall begin with an alphabetic character, not a digit or special character (e.g. names like “2parameters” are not allowed).
    - A formula must not be longer than 255 characters.
  - the LCIA results for all EF methods must be declared in the reference process of the model


## 3.0.7

- update eILCD schema (lifeCycleModel dataset) to 2.0


## 3.0.4

- add "EU+EFTA+UK" to locations


## 3.0.3

- remove checking of DQR declaration for Data Quality Indicators "Completeness" and "Methodological appropriateness and consistency" as these are not scored in EF
- remove checking for review report and all DQR declarations in supporting sub-datasets (declaring compliance system "Environmental Footprint non-primary supporting data set" - UUID 2f8a3ebd-befc-4ea9-a6de-34bb6d426d2f). 
