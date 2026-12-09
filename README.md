# ILCD validation profiles

Validation profiles for [ilcd-validation](https://central.sonatype.com/artifact/com.okworx.ilcd.validation/ilcd-validation),
which validates life cycle assessment datasets in the ILCD format. A profile bundles the XML schemas, validation rules
(XSLT stylesheets), categories and reference lists for one context, for example a version of the Environmental
Footprint (`ef/`), ILCD+EPD and the EPD platforms that use it (`epd/`), or the ILCD format itself (`ilcd/`).

The profiles are maintained by ok\*worx, which becomes [Ardetta GmbH](https://ardetta.net) on 1 January 2027, and are
released to Maven Central under the group ID `com.okworx.ilcd.validation.profiles`. The `com.okworx` identifiers will
stay the same after the change, so existing users don't have to change anything.

Contact: developer@okworx.com

The source is public so that everyone can see what the profiles check. We don't accept pull requests or issues here;
please send questions and bug reports to the contact address above.

## License

Copyright (c) 2020-2026 ok\*worx

GNU Lesser General Public License, version 3: see [COPYING.LESSER](COPYING.LESSER) and [COPYING](COPYING).
Third-party material such as the ILCD schemas and the reference data keeps its own terms, see [NOTICE.md](NOTICE.md).

## Tests

Profile modules inheriting from `validation-profiles` 1.0.7 or later run tests against their built profile jar with
ilcd-validation during `mvn verify` / `mvn install`: tests for all modules, and validation cases (datasets with the expected
messages in their header) in each module's `src/test/resources`. See `profile-test-harness/README.md`.

## Release

To release a new version of a profile, change directory to the profile project.

The first command will remove the `-SNAPSHOT` from the version, create a commit with a git tag ([profile-name]-[version]).
Then it will create a new commit with the next version and push the commits.
If you want to skip the push you can add `-DpushChanges=false` to the command:

```bash
mvn release:prepare 
```

Now perform the actual release. It will check out the previous commit, sign the artifact and upload to maven central.
In case you skipped the git push, you have to add `-DlocalCheckout=true`:

```bash
mvn release:perform
```

Note: the release plugin pushes to the GitHub repo over HTTPS with git's own credentials, for example after
`gh auth setup-git`.

## Releasing a parent POM

To release only the parent POM, use the `-N` option:

`mvn -N clean release:prepare`
`mvn -N release:perform -P release-parent-only`

If the parent refers to a snapshot of `profile-test-harness` (property `profile-test-harness.version`), release the
harness first (`mvn release:prepare` and `mvn release:perform` in `profile-test-harness`), set the property to the
released version, and then release the parent.

Then set the parent version in all profile modules with

`mvn versions:update-parent -DparentVersion=1.0.4`

from the project root and validate with

`mvn validate`

## Dependency updates

When an updated profile has been released that is used as a dependency by multiple other profiles,
easily find out where it may need to be updated using the Maven versions plugin from the intermediate
folder (`ef` etc.):

```bash
ef$ mvn versions:display-dependency-updates
```


## Reference lists

The reference lists of a profile (`*.ser.z`, e.g. the elementary flows of the EF and ILCD profiles) are created from
spreadsheets with `ReferenceListCreator` of ilcd-validation. The JRC spreadsheets are not part of this repository;
`reference_data/README.md` says where to get them. After creating or updating an
elementary flows list, rewrite it so that it compresses better (about a third smaller, same content):

```bash
java reference_data/SortReferenceList.java ef/EF-3.1/src/main/resources/eu/europa/ec/jrc/lca/ilcd/reference/EF_elementary_flows_rev3.1.ser.z
```

The lists of other reference objects are only a few KB and don't need this.


## How profiles are organized

There are basically three options to create a profile:

- Independent: The profile does not reuse any other profile
- Extend: The profile uses another profile and overwrites or/and extends files
- Inclusion: The profile may has own properties / files but it also includes aspects of one or more other profiles

> __Attention__: Before you can use the described archetype, you have to install it: cd in the `archetype` directory and run `mvn install`.

### Independent

An independent profile has all its configuration and files inside. The project structure is as follows:

```
├── src
│   └── main
│       └── resources
│           ├── META-INF
│           └── (...)

```

The MANIFEST.MF File is located inside `src/main/resources/META-INF`. The Manifest contains all properties of the profile.
Every file that is referenced in the Manifest can be placed under the path `src/main/resources/`.

The profile can then be build with maven `mvn install`. The configuration of the build process is done in the root pom,
the only thing that needs be added is:

```bash
mvn archetype:generate \
    -DarchetypeGroupId=com.okworx.ilcd.validation.profiles \
    -DarchetypeArtifactId=generate-profile \
    -DgroupId=com.okworx.ilcd.validation.profiles \
    -DartifactId=<artifact-id> \
    -Dversion=1.0.0
```

### Extend

This option takes another profile and overwrites or adds new files to it. It extracts the parent profile and copies
the files from the project over it.

You can create a new profile of this type with following command: 

```bash
mvn archetype:generate \
    -DarchetypeGroupId=com.okworx.ilcd.validation.profiles \
    -DarchetypeArtifactId=generate-profile \
    -DgroupId=com.okworx.ilcd.validation.profiles \
    -DartifactId=<artifact-id> \
    -Dversion=1.0.0 \
    -DextendProfile=yes \
    -DparentProfileGroupId=com.okworx.ilcd.validation.profiles \
    -DparentProfileArtifactId=<parent-profile-artifactId> \
    -DparentProfileVersion=<parent-profile-version>
```


### Include

This option bundles other profiles as included. This works by including the jars of the profiles into the final jar.
You can select which aspects of the included profile will be executed. Aspects can be additive (every selected will be executed)
or they will overwrite (the last selected will be used). The following table lists all aspects with its behavior:   

| Aspect                    | Manifest-Property Names                               | Behavior  |
|---------------------------|-------------------------------------------------------|-----------|
| XML Schema Validity       | Profile-SchemasPath, Profile-Schemas                  | additive  |
| Custom Validity           | Profile-StylesheetsPath, Profile-ValidationStylesheet | additive |
| Categories                | Profile-Categories                                    | overwrite |
| ReferenceElementaryFlows  | Profile-ReferenceElementaryFlows                      | overwrite |
| ReferenceObjectsOther     | Profile-ReferenceObjectsOther                         | additive  |


 ```bash
mvn archetype:generate \
    -DarchetypeGroupId=com.okworx.ilcd.validation.profiles \
    -DarchetypeArtifactId=generate-profile \
    -DgroupId=com.okworx.ilcd.validation.profiles \
    -DartifactId=<artifact-id> \
    -Dversion=1.0.0 \
    -DincludeProfiles=yes \
    -DincludedProfileGroupId=com.okworx.ilcd.validation.profiles \
    -DincludedProfileArtifactId= \
    -DincludedProfileVersion= 
 ```

The configuration is only partly done automatically. You need to set the properties in the MANIFEST.MF file. Amongst other,
you have to define which aspects of the included profile you want to include. The following is the relevant configuration
of included profiles:

```manifest
Profile-Include-1-Jar: example-profile.jar #this is the filename of the jar (without version)
Profile-Include-1-Select: Schemas, Stylesheet, ReferenceObjectsOther# comma separated list of the desired aspects
```

To include more profiles, add more entries to the Manifest (incremented number) and as dependency in the pom.xml. 