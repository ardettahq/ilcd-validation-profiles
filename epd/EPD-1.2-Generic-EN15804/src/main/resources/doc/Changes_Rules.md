## 2.7.0

- Check for valid amount on results in process datasets (via EPD-1.2-Generic profile).
- Check for valid amount on reference flow(s) in process datasets (via EPD-1.2-Generic profile).
- Update reference objects - add RMI/TMR total and subtotal indicators (via EPD-1.2-Generic profile).
- Check for version number in flow datasets (via EPD-1.2-Generic profile).


## 2.6.0

- Downgrade checks for missing C1-C4 and D to warnings (via EPD-1.2-15804 profile).
- Remove checks for negative values also for LCI indicators as they would sometimes cause false positives and need to be revised (via EPD-1.2-15804 profile).
- Validation messages for missing C1-C4 now include the compliance system they are being checked against (via EPD-1.2-15804 profile).


## 2.5.1

- Fix checking for exactly one default scenario.


## 2.5.0

- Update reference data (MLC 2025.1).
- Fix incomplete checking for C1-C4, now these are individually checked.


## 2.4.0

- Background database may also be One Click LCA database. Update reference data (One Click LCA database).


## 2.3.0

- Remove checks for negative values as these would sometimes cause false positives and need to be revised.


## 2.2.0

- Update reference data (ecoinvent 3.11, EN 15804+A2 (EF3.1) compliance system, GWP-IOBC methods).


## 2.1.0

- Add support for material property "weight per piece" (kg).


## 2.0.2
 
- Fix issue with reference ojects.


## 2.0.1

- Fix mandatory modules for EN15804+A1.


## 2.0.0

**This release replaces both EPD-1.2-Generic-EN15804_A1 and EPD-1.2-Generic-EN15804_A2.**

- Automatically distinguish between EN15804+A1, +A2 (EF 3.0) and +A2 (EF 3.1).
