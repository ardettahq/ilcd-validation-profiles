<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<!-- common stylesheet for validation v1.0 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:common="http://lca.jrc.it/ILCD/Common">

    <!-- Changelog

    1.5
        - bump common to 1.6

    1.4
        - add UUIDs for required documents acc. to EF 3.1
        - drop outdated UUIDs for EF 3.0

    1.3
        - add EF 3.1

    1.2
        - bump common to 1.1

    1.1
        - add EF 4.0

    -->

    <xsl:import href="common-1.6.xsl"/>

    <xsl:output method="text" omit-xml-declaration="yes" indent="no"/>

    <xsl:variable name="debug_local" select="false()"/>


    <xsl:variable name="Req_PEFCRs_PEF_UUID" select="'909ae358-42e0-4365-8767-22b92c3229f4'"/>
    <xsl:variable name="Req_PEFCRs_PEF_Name" select="'COM Recommendation (EU) 2021/2279 Annex II Part A. Requirements to develop PEFCRs and perform PEF studies in compliance with an existing PEFCR'"/>
    <xsl:variable name="Req_PEFCRs_PEF_Name_and_UUID" select="concat('&quot;', $Req_PEFCRs_PEF_Name, '&quot; (', $Req_PEFCRs_PEF_UUID, ')')"/>

    <xsl:variable name="Req_OEFSRs_OEF_UUID" select="'cec792b1-58ce-4310-bc09-6612256633b8'"/>
    <xsl:variable name="Req_OEFSRs_OEF_Name" select="'COM Recommendation (EU) 2021/2279 Annex IV Part A. Requirements to develop OEFSRs and perform OEF studies in compliance with an existing OEFSR'"/>
    <xsl:variable name="Req_OEFSRs_OEF_Name_and_UUID" select="concat('&quot;', $Req_OEFSRs_OEF_Name, '&quot; (', $Req_OEFSRs_OEF_UUID, ')')"/>

    <xsl:variable name="PEF_Method_UUID" select="'779fb9ea-de54-4707-b7fc-6154661552b5'"/>
    <xsl:variable name="PEF_Method_Name" select="'COM Recommendation (EU) 2021/2279 Annex I. PEF Method'"/>
    <xsl:variable name="PEF_Method_Name_and_UUID" select="concat('&quot;', $PEF_Method_Name, '&quot; (', $PEF_Method_UUID, ')')"/>

    <xsl:variable name="OEF_Method_UUID" select="'cbeab91f-74a4-4b5a-84dc-69915a22dc71'"/>
    <xsl:variable name="OEF_Method_Name" select="'COM Recommendation (EU) 2021/2279 Annex III. OEF Method'"/>
    <xsl:variable name="OEF_Method_Name_and_UUID" select="concat('&quot;', $OEF_Method_Name, '&quot; (', $OEF_Method_UUID, ')')"/>

    <xsl:variable name="EF_supporting_dataset_UUID" select="'2f8a3ebd-befc-4ea9-a6de-34bb6d426d2f'"/>
    <xsl:variable name="EF_supporting_dataset_Name" select="'Environmental Footprint non-primary supporting data sets'"/>
    <xsl:variable name="EF_supporting_dataset_Name_and_UUID" select="concat('&quot;', $EF_supporting_dataset_Name, '&quot; (', $EF_supporting_dataset_UUID, ')')"/>
    <xsl:variable name="ILCD_EL_UUID" select="'d92a1a12-2545-49e2-a585-55c259997756'"/>
    <xsl:variable name="ILCD_EL_Name" select="'ILCD Data Network entry-level'"/>
    <xsl:variable name="ILCD_EL_Name_and_UUID" select="concat('&quot;', $ILCD_EL_Name, '&quot; (', $ILCD_EL_UUID, ')')"/>
    <xsl:variable name="ISO_14040_UUID" select="'1ea48531-e397-4ca7-ac08-056e4fa11826'"/>
    <xsl:variable name="ISO_14040_Name" select="'ISO 14040'"/>
    <xsl:variable name="ISO_14040_Name_and_UUID" select="concat('&quot;', $ISO_14040_Name, '&quot; (', $ISO_14040_UUID, ')')"/>
    <xsl:variable name="ISO_14044_UUID" select="'1adb438d-4a8b-4919-885e-0a66da3c0f2a'"/>
    <xsl:variable name="ISO_14044_Name" select="'ISO 14044'"/>
    <xsl:variable name="ISO_14044_Name_and_UUID" select="concat('&quot;', $ISO_14044_Name, '&quot; (', $ISO_14044_UUID, ')')"/>

    <xsl:variable name="EF_2_0_UUID" select="'c2633e08-f120-4def-b761-a63acbd75d8c'"/>
    <xsl:variable name="EF_2_0_Name" select="'Environmental Footprint 2.0'"/>
    <xsl:variable name="EF_2_0_Name_and_UUID" select="concat('&quot;', $EF_2_0_Name, '&quot; (', $EF_2_0_UUID, ')')"/>

    <xsl:variable name="EF_3_0_UUID" select="'3f5b0b56-60e6-4df7-869d-a811830386d9'"/>
    <xsl:variable name="EF_3_0_Name" select="'Environmental Footprint 3.0'"/>
    <xsl:variable name="EF_3_0_Name_and_UUID" select="concat('&quot;', $EF_3_0_Name, '&quot; (', $EF_3_0_UUID, ')')"/>

    <xsl:variable name="EF_3_1_UUID" select="'0eb2b770-2cb1-43cf-9fbc-215df36fe9f0'"/>
    <xsl:variable name="EF_3_1_Name" select="'Environmental Footprint 3.1'"/>
    <xsl:variable name="EF_3_1_Name_and_UUID" select="concat('&quot;', $EF_3_1_Name, '&quot; (', $EF_3_1_UUID, ')')"/>

    <xsl:variable name="EF_4_0_UUID" select="'d6a16320-0d7e-4b53-8248-1a74413ec87a'"/>
    <xsl:variable name="EF_4_0_Name" select="'Environmental Footprint 4.0'"/>
    <xsl:variable name="EF_4_0_Name_and_UUID" select="concat('&quot;', $EF_4_0_Name, '&quot; (', $EF_4_0_UUID, ')')"/>

    <xsl:variable name="EF_type_primary" select="'primary'"/>
    <xsl:variable name="EF_type_supporting" select="'supporting'"/>

    <xsl:variable name="EF_2_0" select="'EF 2.0'"/>
    <xsl:variable name="EF_3_0" select="'EF 3.0'"/>
    <xsl:variable name="EF_3_1" select="'EF 3.1'"/>
    <xsl:variable name="EF_4_0" select="'EF 4.0'"/>


    <xsl:template match="/">
        <xsl:call-template name="checkEFComplianceDeclarations"/>
    </xsl:template>


    <!--
    check for:
    - all necessary compliance systems have been declared
    - the level of compliance regarding the different aspects are declared according to the EF Guide
    - no others have been declared
    -->
    <xsl:template name="checkEFComplianceDeclarations">
        <!--
            We will first check for a "supporting dataset" declaration. If one is found, we will
            check it against the requirements for such datasets. If none is found, we assume
            it's a full EF dataset, and then we check it against all necessary declarations for
            EF datasets.
        -->

        <xsl:variable name="complianceDeclarations" select="/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance"/>

        <xsl:if test="$debug_local">
            <xsl:message>DEBUG declarations found: <xsl:value-of select="count($complianceDeclarations)"/></xsl:message>
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">DEBUG declarations found: <xsl:value-of select="count($complianceDeclarations)"/></xsl:with-param>
            </xsl:call-template>
        </xsl:if>


        <xsl:variable name="ef_type">
            <xsl:call-template name="getEFType">
                <xsl:with-param name="complianceSection" select="$complianceDeclarations"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="ef_version">
            <xsl:call-template name="getEFVersion">
                <xsl:with-param name="complianceSection" select="$complianceDeclarations"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:if test="$debug_local">
            <xsl:message>DEBUG <xsl:value-of select="$ef_type"/> - <xsl:value-of select="$ef_version"/></xsl:message>
        </xsl:if>

        <xsl:choose>
            <xsl:when test="$ef_type=$EF_type_primary">
                <xsl:call-template name="checkEFRequirementsFullDataset">
                    <xsl:with-param name="complianceSection" select="$complianceDeclarations"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$ef_type=$EF_type_supporting">
                <xsl:call-template name="checkEFRequirementsSupportingDataset">
                    <xsl:with-param name="complianceSection" select="$complianceDeclarations"/>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

    </xsl:template>

    <!-- checks the requirements for a supporting dataset according to the EF Guide 2.0 -->
    <xsl:template name="checkEFRequirementsSupportingDataset">
        <xsl:param name="complianceSection"/>

        <xsl:if test="$debug_local">
            <xsl:message>DEBUG checking requirements for supporting EF dataset</xsl:message>
        </xsl:if>

        <xsl:call-template name="requireComplianceDeclaration">
            <xsl:with-param name="complianceSection" select="$complianceSection"/>
            <xsl:with-param name="complianceSystemUUID" select="$EF_supporting_dataset_UUID"/>
            <xsl:with-param name="complianceSystemNameAndUUID" select="$EF_supporting_dataset_Name_and_UUID"/>
        </xsl:call-template>

        <xsl:variable name="has_ef2.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_2_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef3.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_3_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef3.1">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_3_1_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef4.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_4_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <!-- one of EF2.0, EF3.0, EF3.1, EF4.0 must be declared -->
        <xsl:if test="not($has_ef2.0 or $has_ef3.0 or $has_ef3.1 or $has_ef4.0)">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Declaration of one of the compliance systems <xsl:value-of
                        select="concat($EF_2_0_Name_and_UUID, ', ', $EF_3_0_Name_and_UUID, ', ', $EF_3_1_Name_and_UUID, ', ', $EF_4_0_Name_and_UUID)"/> is required
                    but was not found.
                </xsl:with-param>
            </xsl:call-template>
        </xsl:if>

        <!-- only one of EF2.0, EF3.0, EF3.1, EF4.0 must be declared -->
        <xsl:if test="(number($has_ef2.0) + number($has_ef3.0) + number($has_ef3.1) + number($has_ef4.0)) &gt; 1">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">One one of the compliance systems <xsl:value-of
                        select="concat($EF_2_0_Name_and_UUID, ', ', $EF_3_0_Name_and_UUID, ', ', $EF_3_1_Name_and_UUID, ', ', $EF_4_0_Name_and_UUID)"/> may be declared
                    but multiple were found.
                </xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>


    <xsl:template name="checkEFRequirementsFullDataset">
        <xsl:param name="complianceSection"/>

        <xsl:if test="$debug_local">
            <xsl:message>DEBUG checking requirements for full EF dataset</xsl:message>

            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">DEBUG checking requirements for full EF dataset</xsl:with-param>
            </xsl:call-template>
        </xsl:if>

        <xsl:variable name="has_PEFCR_Requirements">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$Req_PEFCRs_PEF_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_OEFCR_Requirements">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$Req_OEFSRs_OEF_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_PEF_Method">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$PEF_Method_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_OEF_Method">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$OEF_Method_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="poss" select="concat($has_PEFCR_Requirements, $has_OEFCR_Requirements, $has_PEF_Method, $has_OEF_Method)"/>
        <xsl:variable name="poss_true_count">
            <xsl:call-template name="substring-count">
                <xsl:with-param name="string" select="$poss"/>
                <xsl:with-param name="substr" select="'true'"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:if test="$debug_local">
            <xsl:message><xsl:value-of select="$has_PEFCR_Requirements"/> # <xsl:value-of select="string(contains($poss, 'true'))"/>  </xsl:message>
            <xsl:message><xsl:value-of select="$has_OEFCR_Requirements"/> # <xsl:value-of select="string(contains($poss, 'true'))"/>  </xsl:message>
            <xsl:message><xsl:value-of select="$has_PEF_Method"/> # <xsl:value-of select="string(contains($poss, 'true'))"/>  </xsl:message>
            <xsl:message><xsl:value-of select="$has_OEF_Method"/> # <xsl:value-of select="string(contains($poss, 'true'))"/>  </xsl:message>

            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">DEBUG <xsl:value-of select="$poss"/> # <xsl:value-of select="$poss_true_count"/></xsl:with-param>
            </xsl:call-template>
        </xsl:if>

        <xsl:choose>
            <!-- one of PEFCR, OEFCR, suggestions_for~ must be declared -->
            <xsl:when test="$poss_true_count=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Declaration of one of the compliance systems <xsl:value-of
                            select="concat($Req_PEFCRs_PEF_Name_and_UUID, ', ', $Req_OEFSRs_OEF_Name_and_UUID, ', ', $PEF_Method_Name_and_UUID, ', ', $OEF_Method_Name_and_UUID)"/> is required
                        but was not found.
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:when>
            <!-- exactly one of PEFCR, OEFCR, suggestions_for~ must be declared -->
            <xsl:when test="$poss_true_count &gt; 1">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Exactly one of the compliance systems <xsl:value-of
                            select="concat($Req_PEFCRs_PEF_Name_and_UUID, ', ', $Req_OEFSRs_OEF_Name_and_UUID, ', ', $PEF_Method_Name_and_UUID, ', ', $OEF_Method_Name_and_UUID)"/> may be declared
                        but multiple were found.
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

        <xsl:call-template name="requireComplianceDeclaration">
            <xsl:with-param name="complianceSection" select="$complianceSection"/>
            <xsl:with-param name="complianceSystemUUID" select="$ILCD_EL_UUID"/>
            <xsl:with-param name="complianceSystemNameAndUUID" select="$ILCD_EL_Name_and_UUID"/>
        </xsl:call-template>

        <xsl:call-template name="requireComplianceDeclaration">
            <xsl:with-param name="complianceSection" select="$complianceSection"/>
            <xsl:with-param name="complianceSystemUUID" select="$ISO_14040_UUID"/>
            <xsl:with-param name="complianceSystemNameAndUUID" select="$ISO_14040_Name_and_UUID"/>
        </xsl:call-template>

        <xsl:call-template name="requireComplianceDeclaration">
            <xsl:with-param name="complianceSection" select="$complianceSection"/>
            <xsl:with-param name="complianceSystemUUID" select="$ISO_14044_UUID"/>
            <xsl:with-param name="complianceSystemNameAndUUID" select="$ISO_14044_Name_and_UUID"/>
        </xsl:call-template>


        <xsl:variable name="has_ef2.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_2_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef3.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_3_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef3.1">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_3_1_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="has_ef4.0">
            <xsl:call-template name="hasComplianceDeclaration">
                <xsl:with-param name="complianceSection" select="$complianceSection"/>
                <xsl:with-param name="complianceSystemUUID" select="$EF_4_0_UUID"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:variable name="ef234" select="concat($has_ef4.0, $has_ef3.1, $has_ef3.0, $has_ef2.0)"/>
        <xsl:variable name="ef234_true_count">
            <xsl:call-template name="substring-count">
                <xsl:with-param name="string" select="$ef234"/>
                <xsl:with-param name="substr" select="'true'"/>
            </xsl:call-template>
        </xsl:variable>

        <xsl:choose>
            <!-- one of EF2.0, EF3.0, EF3.1, EF4.0 must be declared -->
            <xsl:when test="$ef234_true_count=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Declaration of one of the compliance systems <xsl:value-of
                            select="concat($EF_2_0_Name_and_UUID, ', ', $EF_3_0_Name_and_UUID, ', ', $EF_3_1_Name_and_UUID, ', ', $EF_4_0_Name_and_UUID)"/> is required
                        but was not found.
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:when>
            <!-- exactly one of EF2.0, EF3.0, EF3.1, EF4.0 must be declared -->
            <xsl:when test="$ef234_true_count &gt; 1">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Exactly one of the compliance systems <xsl:value-of
                            select="concat($EF_2_0_Name_and_UUID, ', ', $EF_3_0_Name_and_UUID, ', ', $EF_3_1_Name_and_UUID, ', ', $EF_4_0_Name_and_UUID)"/> may be declared
                        but multiple were found.
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

    </xsl:template>

    <!-- ### helper templates ### -->

    <!-- return the type of EF dataset - if compliance for supporting dataset is declared,
         assume it's a supporting dataset; otherwise it is assumed to be a full EF dataset.
    -->
    <xsl:template name="getEFType">
        <xsl:param name="complianceSection"/>

        <xsl:choose>
            <xsl:when test="$complianceSection/common:referenceToComplianceSystem[@refObjectId=$EF_supporting_dataset_UUID]">
                <xsl:value-of select="$EF_type_supporting"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$EF_type_primary"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>


    <!-- return the specific EF version that has been declared -->
    <xsl:template name="getEFVersion">
        <xsl:param name="complianceSection"/>

        <xsl:choose>
            <xsl:when test="$complianceSection/common:referenceToComplianceSystem[@refObjectId=$EF_4_0_UUID]">
                <xsl:value-of select="$EF_4_0"/>
            </xsl:when>
            <xsl:when test="$complianceSection/common:referenceToComplianceSystem[@refObjectId=$EF_3_1_UUID]">
                <xsl:value-of select="$EF_3_1"/>
            </xsl:when>
            <xsl:when test="$complianceSection/common:referenceToComplianceSystem[@refObjectId=$EF_3_0_UUID]">
                <xsl:value-of select="$EF_3_0"/>
            </xsl:when>
            <xsl:when test="$complianceSection/common:referenceToComplianceSystem[@refObjectId=$EF_2_0_UUID]">
                <xsl:value-of select="$EF_2_0"/>
            </xsl:when>
        </xsl:choose>
    </xsl:template>


    <!-- require a specific compliance declaration -->
    <xsl:template name="requireComplianceDeclaration">
        <xsl:param name="complianceSection"/>
        <xsl:param name="complianceSystemUUID"/>
        <xsl:param name="complianceSystemNameAndUUID"/>

        <xsl:if test="not($complianceSection/common:referenceToComplianceSystem[@refObjectId=$complianceSystemUUID])">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Declaration of compliance system <xsl:value-of select="$complianceSystemNameAndUUID"/> is required but was not found.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>


    <!-- check for a specific compliance declaration -->
    <xsl:template name="hasComplianceDeclaration">
        <xsl:param name="complianceSection"/>
        <xsl:param name="complianceSystemUUID"/>

        <xsl:if test="$debug_local">
            <xsl:message>DEBUG hasComplianceDeclaration: found <xsl:value-of select="count($complianceSection/common:referenceToComplianceSystem)"/>, looking for <xsl:value-of
                    select="$complianceSystemUUID"/>, result is <xsl:value-of
                    select="string(count($complianceSection/common:referenceToComplianceSystem[@refObjectId=$complianceSystemUUID])=1)"/></xsl:message>
        </xsl:if>

        <xsl:choose>
            <xsl:when test="count($complianceSection/common:referenceToComplianceSystem[@refObjectId=$complianceSystemUUID])=1">
                <xsl:value-of select="'true'"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="'false'"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template name="substring-count">
        <xsl:param name="string"/>
        <xsl:param name="substr"/>
        <xsl:choose>
            <xsl:when test="contains($string, $substr) and $string and $substr">
                <xsl:variable name="rest">
                    <xsl:call-template name="substring-count">
                        <xsl:with-param name="string" select="substring-after($string, $substr)"/>
                        <xsl:with-param name="substr" select="$substr"/>
                    </xsl:call-template>
                </xsl:variable>
                <xsl:value-of select="$rest + 1"/>
            </xsl:when>
            <xsl:otherwise>0</xsl:otherwise>
        </xsl:choose>
    </xsl:template>


    <xsl:template match="*|@*">
        <xsl:apply-templates select="*|@*"/>
    </xsl:template>

    <xsl:template match="text()"/>

</xsl:stylesheet>
