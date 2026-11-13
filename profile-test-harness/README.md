# Profile tests

Tests that run in the Maven build of every profile module, against the profile jar the module has just built, using
ilcd-validation. They run in the `integration-test` phase (after `package`), so `mvn verify` or `mvn install` runs
them and `mvn test` does not. Skip them with `-DskipITs`.

## Setup

Nothing is needed in a module except inheriting from `validation-profiles` 1.0.7 or later. The parent's
`profile-tests` Maven profile activates in every module that has `src/main/resources/META-INF/MANIFEST.MF`, adds this
harness and ilcd-validation as test dependencies, and configures failsafe to run the tests contained in this jar.

The version of ilcd-validation defaults to the `ilcd-validation.version` property of the parent. A module can override
it:

```xml
<properties>
    <ilcd-validation.version>3.1.0</ilcd-validation.version>
</properties>
```

## Tests for all modules

- `ProfileSanityIT`: the profile jar loads, and all its stylesheets (including those of included profiles) compile.
- `ValidationCaseIT`: validates each validation case of the module (see below) and compares the messages.

To add a test for all modules, add a class named `*IT` here. `ProfileUnderTest` gives access to the profile jar, the
registered profile and the module's test resources.

## Tests for one module

- Validation cases in the module's `src/test/resources`, see below.
- Classes named `*IT` in the module's `src/test/java`. They can use `ProfileUnderTest` too.

## Validation cases

A validation case is either a dataset file or a folder that contains an `ILCD` folder, anywhere below
`src/test/resources`. It is validated with the module's profile (all stylesheets, including those of included
profiles), and the messages of the module's **own** stylesheet are compared with the expected ones. Order and
whitespace don't matter.

The expected messages are stated in the header, i.e. the first XML comment of the dataset. For a folder, the headers
of all datasets in it are combined. A dataset without expectations in its header is not a validation case and is
ignored.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!--
    Test dataset for ... (what is tested and why)

    The dataset is otherwise complete, so only the following messages are expected:

    Validation error: <message>
    Validation warning: <message>
-->
```

- Each line starting with `Validation error:` or `Validation warning:` is an expected message.
- A line containing "no messages" and "expected" (e.g. "so no messages are expected") declares that none are
  expected.
- `Message filter: <regex>` compares only messages that contain a match of the Java regular expression, e.g. when the
  dataset triggers other checks that the validation case isn't about.
- `Stylesheet parameter: <name>=<value>` sets a stylesheet parameter, e.g. `datasetLookupAvailable=false` to test the
  behaviour without the dataset lookup of ilcd-validation. `true` and `false` are passed as booleans.

The headers use the same format as the output of `xsltproc <stylesheet> <dataset>`, so single-file validation cases can
still be checked by hand with `xsltproc`.

### Updating expected messages

When the wording of messages changes, run

```bash
mvn verify -DupdateExpected
```

in the module. Instead of failing, each validation case whose messages differ gets its expected messages replaced with
the actual ones, in place of the old ones in the header. Messages that are still produced keep their order, new ones are
added after them. Review the changes with `git diff` before committing them: update mode accepts whatever the profile
produces, including regressions.

Update mode leaves a validation case failing, to be updated by hand, if

- more than one dataset of a folder lists expected messages,
- no messages are produced any more (state in the header that none are expected instead), or
- messages are produced although the header says that none are expected.

Documentation such as `Changes_Rules.md` should describe the rules (what is checked, error or warning), not quote the
messages, so that it doesn't need to be kept in sync with their wording.
