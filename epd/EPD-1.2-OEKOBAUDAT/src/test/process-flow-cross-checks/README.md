# Process / product flow cross-check scenarios

End-to-end test scenarios for the checks in `oekobaudat-validation.xsl` that compare a process with its product flow:
the reference quantity (Bezugsgröße, `checkReferenceQuantity`) and the biogenic carbon content
(`checkGWPBiogenicCarbonContent`). These checks need the process and its product flow, which they look up by UUID and
version through ilcd-validation (3.1.0 or later). This can't be done with `xsltproc` on a single file like the tests in
`../resources`.

Each folder is one scenario: an `ILCD` folder with a process and, depending on the scenario, one or more versions of
its product flow. The flow files are named so that the `uri` declared in the process doesn't match, so only the lookup
by UUID can find them. The header of each `processes/process.xml` describes the scenario and lists the expected
messages of the cross-checks. Messages from other checks are ignored.

Run all scenarios with

    ./run.sh <path to an ilcd-validation checkout>

which builds the library and the profile, validates each scenario and compares the messages. It exits with a non-zero
status if a scenario fails.

The process and the flow are derived from the `Kalk` example in the ilcd-validation test data
(`src/test/resources/datasets/EPD/ILCD`).
