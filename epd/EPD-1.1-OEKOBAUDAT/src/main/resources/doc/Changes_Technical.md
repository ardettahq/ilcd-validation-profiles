## 1.0.41

- restore enforcement of profile-specific checks
- reverse order of entries in rules changelog
- update reference data


## 1.0.39

- update ÖKOBAUDAT categories (12.10.2020)


## 1.0.37, 1.0.38

- fix technical issue with dependencies resolution


## 1.0.36

- adjust profile description


## 1.0.34

- updated list of background databases


## 1.0.33

- release otherwise unchanged profile after code refactoring / profiles separation


## 1.0.32

- rename to EPD 1.1 ÖKOBAUDAT


## 1.0.31

- set validation for common:other/xs:any in schema to "lax" to avoid validation errors for foreign NSs
- exclude LCI indicator flows from material property checking
 

## 1.0.30

- additional validation rule:
  if reference flow property is "Length": require material property "linear density" (error)


## 1.0.29

- additional validation rules:
  reference flow property is "Area": require material properties "grammage" and "layer thickness" (error)
  reference flow property is "Volume": require material property "gross density" (error)
  reference flow property is something else: require material property "gross density" (warning)
  

## 1.0.28

- error when gross density <> conversion factor to 1 kg


## 1.0.27

- update ÖKOBAUDAT categories


## 1.0.26

- add source datasets for ISO 14025, ISO 21930 to reference objects


## 1.0.25

- add aspect presets
- add source datasets for GaBi 2018 and 2019 to reference objects 


## 1.0.24

- add optional registrationauth. and number in schema


## 1.0.23

- update ÖKOBAUDAT categories


## 1.0.22

- add rule to check for background database


## 1.0.21

- update ÖKOBAUDAT categories


## 1.0.20

- update ÖKOBAUDAT categories
- add classification rule (see RULES.txt)


## 1.0.19

- update ÖKOBAUDAT categories
