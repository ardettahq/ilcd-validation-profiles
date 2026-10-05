# Process / product flow cross-check validation cases

Validation cases for the checks in `oekobaudat-validation.xsl` that compare a process with its product flow: the
reference quantity (Bezugsgröße, `checkReferenceQuantity`), the 'conversion factor to 1 kg' that depends on it
(`checkConversionFactor`) and the biogenic carbon content
(`checkGWPBiogenicCarbonContent`). These checks look up the product flow by UUID and version through ilcd-validation
(3.1.0 or later), so they can't be run with `xsltproc` on a single file.

Each folder is one validation case: an `ILCD` folder with a process and, depending on the case, one or more versions
of its product flow. The flow files are named so that the `uri` declared in the process doesn't match, so only the lookup
by UUID can find them. The header of each `processes/process.xml` describes the validation case and lists the expected
messages. Its `Message filter` restricts the comparison to the messages of these cross-checks, as the example process
triggers other checks too.

The validation cases run with the other tests of this module in the Maven build (`mvn verify`), see
`profile-test-harness/README.md` in the repository root.

The process and the flow are derived from the `Kalk` example in the ilcd-validation test data
(`src/test/resources/datasets/EPD/ILCD`).
