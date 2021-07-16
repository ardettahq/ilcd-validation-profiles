## 1.0.43

- update ÖKOBAUDAT categories (16.07.2021)


## 1.0.42

- update ÖKOBAUDAT categories (01.04.2021)


## 1.0.41

- add rule for checking presence of either A1-A3 or A1, A2 and A3 modules for the 7 LCIA indicators (error)
- exceptions for above rule are datasets in OEKOBAUDAT categories 8.6, 9 and 100 and everything in 9.2.05 whose name doesn't start with "Strom"
- remove warning if no material property "gross density" is declared


## 1.0.40

- add rules for checking material properties:
	- if reference flow property is "Volume": value of material property "gross density" must match value of "conversion factor to 1 kg" (error)
	- if reference flow property is "Area": value of material property "grammage" must match value of "conversion factor to 1 kg" (error)
	- if reference flow property is "Length": value of material property "linear density" must match value of "conversion factor to 1 kg" (error)


## 1.0.39

- update ÖKOBAUDAT categories (12.10.2020)


## 1.0.35

- remove rule where an error would be issued when gross density <> conversion factor to 1 kg


## 1.0.30

- if reference flow property is "Length": require material property "linear density" (error)


## 1.0.29

- if reference flow property is "Area": require material properties "grammage" and "layer thickness" (error)
- if reference flow property is "Volume": require material property "gross density" (error)
- if reference flow property is something else: require material property "gross density" (warning)


## 1.0.28

- error when gross density <> conversion factor to 1 kg


## 1.0.22

- error when no background database has been declared (currently either generic GaBi or ecoinvent)


## 1.0.20

- error if not at least 3 category levels are present


## 1.0.17

- check whether a valid reference flow property is present in the reference flow dataset


## 1.0.15

- error if module D is declared, but no module C now only on dataset level and not per indicator


## 1.0.8

- error if module D is declared, but no module C


## 1.0.7

- the name of the required material property has been corrected to be "gross density"


## 1.0.6

- error if classId attribute for category (e.g. "2.13.01") is not present


## 1.0.5

- warning if any indicator value for modules A1,A2,A3,A1-A3 is negative except for GWP/POPC/CRU/MFR/MER/EEx


## 1.0.0-1.0.4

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

- reference to dataset format: both 'ILCD format 1.1' and 'EPD Data Format Extensions' must be declared

- all indicators must be present

- module name must be one of A1|A2|A3|A4|A5|A1-A3|B1|B2|B3|B4|B5|B6|B7|C1|C2|C3|C4|D

- error if for a product flow no material properties have been declared
- warning if for a product flow the "raw density" material property has not been declared
