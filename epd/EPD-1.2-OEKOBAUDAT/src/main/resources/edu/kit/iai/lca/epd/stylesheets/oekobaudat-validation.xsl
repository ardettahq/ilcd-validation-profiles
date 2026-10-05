<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013"
                xmlns:epd2="http://www.indata.network/EPD/2019" xmlns:matml="http://www.matml.org/">

    <xsl:import href="validate-common-1.8.xsl"/>

    <!-- set to true by ilcd-validation if datasets of the same validation run can be looked up by UUID
         via document('ilcd-dataset:<type>/<uuid>') -->
    <xsl:param name="datasetLookupAvailable" select="false()"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="process:processDataSet">
        <xsl:call-template name="checkFieldsPresence"/>

        <!-- check for negative values, copied from EPD-1.2-EN15804 while checks are suspended there -->
        <!-- constants -->
        <xsl:variable name="Compliance_15804_A1" select="'b00f9ec0-7874-11e3-981f-0800200c9a66'"/>
        <xsl:variable name="Compliance_15804_A2_EF30" select="'c0016b33-8cf7-415c-ac6e-deba0d21440d'"/>
        <xsl:variable name="Compliance_15804_A2_EF31" select="'d4aa3ec7-b1d7-4a4a-a6cb-37af88dcc902'"/>

        <!-- which compliance systems have been declared -->
        <xsl:variable name="complianceA1_declared" select="count(/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = $Compliance_15804_A1])"/>
        <xsl:variable name="complianceA2_EF30_declared" select="count(/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = $Compliance_15804_A2_EF30])"/>
        <xsl:variable name="complianceA2_EF31_declared" select="count(/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = $Compliance_15804_A2_EF31])"/>

        <xsl:variable name="A1LCIAIndicatorsLiteral">
            <LCIAIndicator name="AP" uuid="b4274add-93b7-4905-a5e4-2e878c4e4216" version="" unit="bc50c624-a9bc-45b1-a9b0-e6b10d00476f"/>
            <LCIAIndicator name="GWP" uuid="77e416eb-a363-4258-a04e-171d843a6460" version="" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" negativeAllowed="true"/>
            <LCIAIndicator name="EP" uuid="f58827d0-b407-4ec6-be75-8b69efb98a0f" version="" unit="67b5401d-873c-485f-bcf3-6ae83b918822"/>
            <LCIAIndicator name="ODP" uuid="06dcd26f-025f-401a-a7c1-5e457eb54637" version="" unit="88054749-b0a6-47ea-a82b-dc5b29326512"/>
            <LCIAIndicator name="POCP" uuid="1e84a202-dae6-42aa-9e9d-71ea48b8be00" version="" unit="01c26c17-9a76-406e-8295-f17b55fd909e" negativeAllowed="true"/>
            <LCIAIndicator name="ADPE" uuid="f7c73bb9-ab1a-4249-9c6d-379a0de6f67e" version="" unit="54ccd2d9-a32a-4fc2-923d-f2c8c93e89d4"/>
            <LCIAIndicator name="ADPF" uuid="804ebcdf-309d-4098-8ed8-fdaf2f389981" version="" unit="93a60a57-a3c8-11da-a746-0800200c9a66"/>
        </xsl:variable>

        <xsl:variable name="A2EF30LCIAIndicatorsLiteral">
            <LCIAIndicator name="AP" uuid="b5c611c6-def3-11e6-bf01-fe55135034f3" version="01.03.009" unit="42e089ac-92bf-4bf2-8ca1-5fc40d18f2ed"/>
            <LCIAIndicator name="GWP-total" uuid="6a37f984-a4b3-458a-a20a-64418c145fa2" version="04.00.016" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-biogenic" uuid="2356e1ab-0185-4db5-86e5-16de51c7485c" version="01.00.005" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-fossil" uuid="5f635281-343e-44fb-83df-1971b155e6b6" version="01.00.008" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-luluc" uuid="4331bbdb-978a-490d-8707-eeb047f01a55" version="01.00.005" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" optional="true"/>
            <LCIAIndicator name="ETP-fw" uuid="ee1082d1-b0f7-43ca-a1f0-21e2a4a74511" version="01.00.002" unit="aa959ded-f1eb-4efb-9c5c-2d60be36b3e6" optional="true"/>
            <LCIAIndicator name="PM" uuid="b5c602c6-def3-11e6-bf01-fe55135034f3" version="02.00.011" unit="3883559b-648f-4afc-8ba2-0bd24f3affa3" optional="true"/>
            <LCIAIndicator name="EP-marine" uuid="b5c619fa-def3-11e6-bf01-fe55135034f3" version="02.00.010" unit="d05bb823-ecdf-4686-8c40-bf1d9257859f"/>
            <LCIAIndicator name="EP-freshwater" uuid="b53ec18f-7377-4ad3-86eb-cc3f4f276b2b" version="01.00.010" unit="0429039d-a61d-4590-ba67-aa4a20a810a1"/>
            <LCIAIndicator name="EP-terrestrial" uuid="b5c614d2-def3-11e6-bf01-fe55135034f3" version="01.02.009" unit="71b4d617-0ec9-4d3f-b65e-e438940c2401"/>
            <LCIAIndicator name="HTP-c" uuid="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" version="01.00.003" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
            <LCIAIndicator name="HTP-nc" uuid="3af763a5-b7a1-48c9-9cee-1f223481fcef" version="01.00.002" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
            <LCIAIndicator name="IRP" uuid="b5c632be-def3-11e6-bf01-fe55135034f3" version="01.00.011" unit="456b05bf-1415-44a9-9993-02452f554c09" optional="true"/>
            <LCIAIndicator name="SQP" uuid="b2ad6890-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="f130951c-e67f-4f7f-8dd4-665de3974e18" optional="true"/>
            <LCIAIndicator name="ODP" uuid="b5c629d6-def3-11e6-bf01-fe55135034f3" version="02.00.012" unit="d9e957c9-7309-4474-bf3a-7777df6c4e5b"/>
            <LCIAIndicator name="POCP" uuid="b5c610fe-def3-11e6-bf01-fe55135034f3" version="02.00.013" unit="d27c25f8-fbc1-44c6-b47b-4adbae4199c6"/>
            <LCIAIndicator name="ADP-f" uuid="b2ad6110-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="93a60a57-a3c8-11da-a746-0800200c9a66"/>
            <LCIAIndicator name="ADP-mm" uuid="b2ad6494-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="54ccd2d9-a32a-4fc2-923d-f2c8c93e89d4"/>
            <LCIAIndicator name="WDP" uuid="b2ad66ce-c78d-11e6-9d9d-cec0c932ce01" version="03.00.014" unit="6ae2df01-888e-46c8-b17d-49fa3869b476"/>
        </xsl:variable>

        <xsl:variable name="A2EF31LCIAIndicatorsLiteral">
            <LCIAIndicator name="AP" uuid="b5c611c6-def3-11e6-bf01-fe55135034f3" version="01.04.000" unit="42e089ac-92bf-4bf2-8ca1-5fc40d18f2ed"/>
            <LCIAIndicator name="GWP-total" uuid="a7ea142a-9749-11ed-a8fc-0242ac120002" version="01.00.000" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-biogenic" uuid="a7ea186c-9749-11ed-a8fc-0242ac120002" version="01.00.000" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-fossil" uuid="a7ea19c0-9749-11ed-a8fc-0242ac120002" version="01.00.000" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1"/>
            <LCIAIndicator name="GWP-luluc" uuid="a7ea1ae2-9749-11ed-a8fc-0242ac120002" version="01.00.000" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" optional="true"/>
            <LCIAIndicator name="ETP-fw" uuid="05316e7a-b254-4bea-9cf0-6bf33eb5c630" version="01.00.000" unit="aa959ded-f1eb-4efb-9c5c-2d60be36b3e6" optional="true"/>
            <LCIAIndicator name="PM" uuid="b5c602c6-def3-11e6-bf01-fe55135034f3" version="02.00.011" unit="3883559b-648f-4afc-8ba2-0bd24f3affa3" optional="true"/>
            <LCIAIndicator name="EP-marine" uuid="b5c619fa-def3-11e6-bf01-fe55135034f3" version="02.00.010" unit="d05bb823-ecdf-4686-8c40-bf1d9257859f"/>
            <LCIAIndicator name="EP-freshwater" uuid="b53ec18f-7377-4ad3-86eb-cc3f4f276b2b" version="01.00.010" unit="0429039d-a61d-4590-ba67-aa4a20a810a1"/>
            <LCIAIndicator name="EP-terrestrial" uuid="b5c614d2-def3-11e6-bf01-fe55135034f3" version="01.02.009" unit="71b4d617-0ec9-4d3f-b65e-e438940c2401"/>
            <LCIAIndicator name="HTP-c" uuid="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" version="01.01.000" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
            <LCIAIndicator name="HTP-nc" uuid="7cfdcfcf-b222-4b26-888a-a55f9fbf7ac8" version="01.00.000" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
            <LCIAIndicator name="IRP" uuid="b5c632be-def3-11e6-bf01-fe55135034f3" version="01.00.011" unit="456b05bf-1415-44a9-9993-02452f554c09" optional="true"/>
            <LCIAIndicator name="SQP" uuid="b2ad6890-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="f130951c-e67f-4f7f-8dd4-665de3974e18" optional="true"/>
            <LCIAIndicator name="ODP" uuid="b5c629d6-def3-11e6-bf01-fe55135034f3" version="02.00.012" unit="d9e957c9-7309-4474-bf3a-7777df6c4e5b"/>
            <LCIAIndicator name="POCP" uuid="b5c610fe-def3-11e6-bf01-fe55135034f3" version="02.01.000" unit="d27c25f8-fbc1-44c6-b47b-4adbae4199c6"/>
            <LCIAIndicator name="ADP-f" uuid="b2ad6110-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="93a60a57-a3c8-11da-a746-0800200c9a66"/>
            <LCIAIndicator name="ADP-mm" uuid="b2ad6494-c78d-11e6-9d9d-cec0c932ce01" version="01.00.010" unit="54ccd2d9-a32a-4fc2-923d-f2c8c93e89d4"/>
            <LCIAIndicator name="WDP" uuid="b2ad66ce-c78d-11e6-9d9d-cec0c932ce01" version="03.00.014" unit="6ae2df01-888e-46c8-b17d-49fa3869b476"/>
        </xsl:variable>

        <xsl:variable name="A1LCIAIndicators"
                      select="document('')//xsl:variable[@name='A1LCIAIndicatorsLiteral']/*" />

        <xsl:variable name="A2EF30LCIAIndicators"
                      select="document('')//xsl:variable[@name='A2EF30LCIAIndicatorsLiteral']/*[not(@optional='true')]" />

        <xsl:variable name="A2EF31LCIAIndicators"
                      select="document('')//xsl:variable[@name='A2EF31LCIAIndicatorsLiteral']/*[not(@optional='true')]" />

        <!-- Matrix: which indicator/module combinations may be negative (yes), must not be negative (no), or are not relevant (n.rel).
             Source: Pruefregel_negativeVorzeichen_2025-04-30_nachBespr.xlsx, agreed with T. Brockmann.
             uuid    = EF 3.0 UUID; uuidEF31 = EF 3.1 UUID (only set where the UUID differs between EF 3.0 and 3.1).
             Modules A1, A2, A3, B2–B5, B7, C1–C4 individually are not listed → not checked. -->
        <xsl:variable name="negativeValuesMatrixLiteral">
            <!-- Core environmental impact indicators -->
            <indicator name="GWP-total"      uuid="6a37f984-a4b3-458a-a20a-64418c145fa2" uuidEF31="a7ea142a-9749-11ed-a8fc-0242ac120002"  A1-A3="yes" A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="GWP-fossil"     uuid="5f635281-343e-44fb-83df-1971b155e6b6" uuidEF31="a7ea19c0-9749-11ed-a8fc-0242ac120002"  A1-A3="no"  A4="no"  A5="no"  B1="yes" B6="no"  C1-C4="yes" A1-C4="yes" D="yes"/>
            <indicator name="GWP-biogenic"   uuid="2356e1ab-0185-4db5-86e5-16de51c7485c" uuidEF31="a7ea186c-9749-11ed-a8fc-0242ac120002"  A1-A3="yes" A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="GWP-luluc"      uuid="4331bbdb-978a-490d-8707-eeb047f01a55" uuidEF31="a7ea1ae2-9749-11ed-a8fc-0242ac120002"  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="ODP"            uuid="b5c629d6-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="AP"             uuid="b5c611c6-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="EP-freshwater"  uuid="b53ec18f-7377-4ad3-86eb-cc3f4f276b2b"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="EP-marine"      uuid="b5c619fa-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="EP-terrestrial" uuid="b5c614d2-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="POCP"           uuid="b5c610fe-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="ADP-mm"         uuid="b2ad6494-c78d-11e6-9d9d-cec0c932ce01"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="ADP-f"          uuid="b2ad6110-c78d-11e6-9d9d-cec0c932ce01"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="WDP"            uuid="b2ad66ce-c78d-11e6-9d9d-cec0c932ce01"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <!-- Additional environmental impact indicators -->
            <indicator name="PM"             uuid="b5c602c6-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="IRP"            uuid="b5c632be-def3-11e6-bf01-fe55135034f3"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="ETP-fw"         uuid="ee1082d1-b0f7-43ca-a1f0-21e2a4a74511" uuidEF31="05316e7a-b254-4bea-9cf0-6bf33eb5c630"  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="HTP-c"          uuid="2299222a-bbd8-474f-9d4f-4dd1f18aea7c"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="HTP-nc"         uuid="3af763a5-b7a1-48c9-9cee-1f223481fcef"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="SQP"            uuid="b2ad6890-c78d-11e6-9d9d-cec0c932ce01"                                                  A1-A3="yes" A4="yes" A5="yes" B1="yes" B6="yes" C1-C4="yes" A1-C4="yes" D="yes"/>
            <!-- Indicators describing resource use (exchanges) -->
            <indicator name="PERE"           uuid="20f32be5-0398-4288-9b6d-accddd195317"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="PERM"           uuid="fb3ec0de-548d-4508-aea5-00b73bf6f702"                                                  A1-A3="no"  A4="yes" A5="yes" B1="yes" B6="no"  C1-C4="yes" A1-C4="no"  D="yes"/>
            <indicator name="PERT"           uuid="53f97275-fa8a-4cdd-9024-65936002acd0"                                                  A1-A3="no"  A4="yes" A5="yes" B1="yes" B6="no"  C1-C4="yes" A1-C4="no"  D="yes"/>
            <indicator name="PENRE"          uuid="ac857178-2b45-46ec-892a-a9a4332f0372"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="PENRM"          uuid="1421caa0-679d-4bf4-b282-0eb850ccae27"                                                  A1-A3="no"  A4="yes" A5="yes" B1="yes" B6="no"  C1-C4="yes" A1-C4="no"  D="yes"/>
            <indicator name="PENRT"          uuid="06159210-646b-4c8d-8583-da9b3b95a6c1"                                                  A1-A3="no"  A4="yes" A5="yes" B1="yes" B6="no"  C1-C4="yes" A1-C4="no"  D="yes"/>
            <indicator name="SM"             uuid="c6a1f35f-2d09-4f54-8dfb-97e502e1ce92"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="RSF"            uuid="64333088-a55f-4aa2-9a31-c10b07816787"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="NRSF"           uuid="89def144-d39a-4287-b86f-efde453ddcb2"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="FW"             uuid="3cf952c8-f3a4-461d-8c96-96456ca62246"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <!-- Environmental information describing waste categories (exchanges) -->
            <indicator name="HWD"            uuid="430f9e0f-59b2-46a0-8e0d-55e0e84948fc"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="NHWD"           uuid="b29ef66b-e286-4afa-949f-62f1a7b4d7fa"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <indicator name="RWD"            uuid="3449546e-52ad-4b39-b809-9fb77cea8ff6"                                                  A1-A3="no"  A4="no"  A5="no"  B1="no"  B6="no"  C1-C4="no"  A1-C4="no"  D="yes"/>
            <!-- Environmental information describing output flows (exchanges) -->
            <indicator name="CRU"            uuid="a2b32f97-3fc7-4af2-b209-525bc6426f33"                                                  A1-A3="n.rel" A4="no"    A5="no"    B1="no"    B6="no"    C1-C4="no"    A1-C4="no"    D="n.rel"/>
            <indicator name="MFR"            uuid="d7fe48a5-4103-49c8-9aae-b0b5dfdbd6ae"                                                  A1-A3="n.rel" A4="no"    A5="no"    B1="no"    B6="no"    C1-C4="no"    A1-C4="no"    D="n.rel"/>
            <indicator name="MER"            uuid="59a9181c-3aaf-46ee-8b13-2b3723b6e447"                                                  A1-A3="n.rel" A4="no"    A5="no"    B1="no"    B6="no"    C1-C4="no"    A1-C4="no"    D="n.rel"/>
            <indicator name="EEE"            uuid="4da0c987-2b76-40d6-9e9e-82a017aaaf29"                                                  A1-A3="n.rel" A4="no"    A5="no"    B1="no"    B6="no"    C1-C4="no"    A1-C4="no"    D="n.rel"/>
            <indicator name="EET"            uuid="98daf38a-7a79-46d3-9a37-2b7bd0955810"                                                  A1-A3="n.rel" A4="no"    A5="no"    B1="no"    B6="no"    C1-C4="no"    A1-C4="no"    D="n.rel"/>
        </xsl:variable>

        <xsl:variable name="negativeValuesMatrix"
                      select="document('')//xsl:variable[@name='negativeValuesMatrixLiteral']/*"/>

        <!-- EN 15804+A1 -->
        <xsl:if test="$complianceA1_declared!=0">
            <xsl:call-template name="checkNegativeLCIAIndicators">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A1LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A1'"/>
            </xsl:call-template>
        </xsl:if>

        <!-- EN 15804+A2 (EF 3.0 or EF 3.1): full module coverage via negativeValuesMatrix -->
        <xsl:if test="$complianceA2_EF30_declared!=0 or $complianceA2_EF31_declared!=0">
            <xsl:call-template name="checkNegativeValuesMatrix">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="negativeValuesMatrix" select="$negativeValuesMatrix"/>
            </xsl:call-template>
        </xsl:if>

        <!-- cross-checks with the product flow, which is looked up by UUID and version in the same validation run,
             falling back to its latest version (requires ilcd-validation 3.1.0 or later) -->
        <xsl:if test="$datasetLookupAvailable">
            <xsl:variable name="refExchange" select="/process:processDataSet/process:exchanges/process:exchange[@dataSetInternalID=/process:processDataSet/process:processInformation/process:quantitativeReference/process:referenceToReferenceFlow[1]]"/>
            <xsl:variable name="refFlowReference" select="$refExchange/process:referenceToFlowDataSet"/>
            <xsl:variable name="flow" select="document(concat('ilcd-dataset:flow/', $refFlowReference/@refObjectId, '/', $refFlowReference/@version))/flow:flowDataSet"/>

            <!-- the flow is not available at all, e.g. when a single process is validated -->
            <xsl:if test="not($flow) and string-length($refFlowReference/@refObjectId)!=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">The associated reference flow (UUID <xsl:value-of select="$refFlowReference/@refObjectId"/><xsl:if test="string-length($refFlowReference/@version)!=0">, version <xsl:value-of select="$refFlowReference/@version"/></xsl:if>) cannot be resolved, so the reference quantity (Bezugsgröße) and the biogenic carbon content cannot be checked.</xsl:with-param>
                </xsl:call-template>
            </xsl:if>

            <xsl:if test="$flow">
                <xsl:call-template name="checkReferenceQuantity">
                    <xsl:with-param name="refExchange" select="$refExchange"/>
                    <xsl:with-param name="flow" select="$flow"/>
                </xsl:call-template>

                <!-- EF 3.0: if A1-A3 GWP-biogenic != 0, the product flow must declare its biogenic carbon content -->
                <xsl:if test="$complianceA2_EF30_declared!=0">
                    <xsl:call-template name="checkGWPBiogenicCarbonContent">
                        <xsl:with-param name="gwpBiogenicUUID" select="'2356e1ab-0185-4db5-86e5-16de51c7485c'"/>
                        <xsl:with-param name="complianceLabel" select="'EN15804+A2 EF3.0'"/>
                        <xsl:with-param name="flow" select="$flow"/>
                    </xsl:call-template>
                </xsl:if>

                <!-- EF 3.1: if A1-A3 GWP-biogenic != 0, the product flow must declare its biogenic carbon content -->
                <xsl:if test="$complianceA2_EF31_declared!=0">
                    <xsl:call-template name="checkGWPBiogenicCarbonContent">
                        <xsl:with-param name="gwpBiogenicUUID" select="'a7ea186c-9749-11ed-a8fc-0242ac120002'"/>
                        <xsl:with-param name="complianceLabel" select="'EN15804+A2 EF3.1'"/>
                        <xsl:with-param name="flow" select="$flow"/>
                    </xsl:call-template>
                </xsl:if>
            </xsl:if>
        </xsl:if>

        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="flow:flowDataSet">
        <xsl:call-template name="checkFlowMaterialProperties"/>
    </xsl:template>


    <xsl:variable name="allowedPOsLiteral">
        <po uuid="42398bec-0af8-444e-9221-d40be4c4f553" name="Bau EPD GmbH"/>
        <po uuid="04139674-a3dc-4670-a7e1-c3ca48dd13d9" name="Dachverband Lehm e.V."/>
        <po uuid="d274cff2-5fbd-11db-b0de-0800200c9a66" name="European Aluminium Association"/>
        <po uuid="bdf65bd4-c474-4c23-8269-124ba43fa2b9" name="ift Rosenheim"/>
        <po uuid="d111dbec-b024-4be5-86c5-752d6eb2cf95" name="Institut Bauen und Umwelt e.V."/>
        <po uuid="eb52a9a8-9d0f-40ce-a5c9-7b78f5615e5a" name="Kiwa-Ecobility Experts"/>
        <po uuid="d7fa0337-f279-430d-becf-7f3111a85010" name="Sphera Solutions GmbH"/>
        <po uuid="7ac81002-181b-4302-827e-7ccc1a3730f0" name="Thünen-Institut für Holzforschung"/>
        <po uuid="0a7b3509-8397-416e-80a6-67049070195f" name="SURAP GmbH"/>
    </xsl:variable>

    <xsl:variable name="allowedPOsUUIDs" select="document('')//xsl:variable[@name='allowedPOsLiteral']/*" />


    <xsl:template match="common:referenceToRegistrationAuthority">

        <xsl:variable name="validOptions">
            <xsl:for-each select="$allowedPOsUUIDs">
                <xsl:variable name="currentPOUUID" select="./@uuid"/>
                <xsl:variable name="currentPOName" select="./@name"/>
                <xsl:text>
</xsl:text><xsl:value-of select="$currentPOName"/><xsl:text> (</xsl:text><xsl:value-of select="$currentPOUUID"/><xsl:text>)</xsl:text>
            </xsl:for-each>
        </xsl:variable>

        <xsl:variable name="isValid">
            <xsl:call-template name="checkReferenceAuthority">
                <xsl:with-param name="uuid" select="@refObjectId"/>
            </xsl:call-template>
        </xsl:variable>

<!--        <xsl:message>isvalid: <xsl:value-of select="$isValid"/></xsl:message>-->

        <xsl:if test="$isValid!='true'">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Invalid EPD Program Operator '<xsl:value-of select="common:shortDescription[1]/text()"/> (<xsl:value-of select="@refObjectId"/>)' specified under registrationAuthority. Valid options are <xsl:value-of
                        select="$validOptions"/>.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

    <!-- arguments: uuid - the UUID to check
         returns:   'true' if UUID is in allow-list, empty string if not  -->
    <xsl:template name="checkReferenceAuthority">
        <xsl:param name="uuid"/>

<!--        <xsl:message>checking: <xsl:value-of select="$uuid"/></xsl:message>-->

        <xsl:for-each select="$allowedPOsUUIDs">
            <xsl:variable name="currentPOUUID" select="./@uuid"/>
            <xsl:if test="$currentPOUUID=$uuid">
                <xsl:text>true</xsl:text>
<!--                <xsl:message>it's valid</xsl:message>-->
            </xsl:if>
        </xsl:for-each>
    </xsl:template>


    <xsl:template name="checkNegativeLCIAIndicators">
        <xsl:param name="originalDocument" />
        <xsl:param name="indicatorsList" />
        <xsl:param name="checkingFor" />

        <xsl:for-each select="$indicatorsList">
            <xsl:variable name="expectedIndicatorUUID" select="./@uuid"/>
            <xsl:variable name="expectedIndicatorVersion" select="./@version"/>
            <xsl:variable name="expectedIndicatorName" select="./@name"/>
            <xsl:variable name="expectedIndicatorNegativeAllowed" select="./@negativeAllowed"/>
            <xsl:variable name="count" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$expectedIndicatorUUID]/common:other/epd:amount[string-length(text())!=0])"/>

            <!-- this check has been suspended in the parent generic profile until a set of commonly agreed rules what may be negative is agreed upon -->
            <xsl:for-each select="process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId = $expectedIndicatorUUID]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
                <xsl:if test="$expectedIndicatorNegativeAllowed!='true' and starts-with(., '-')">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCIA indicator <xsl:value-of select="$expectedIndicatorName"/> (<xsl:value-of select="$expectedIndicatorUUID"/>, <xsl:value-of select="$checkingFor"/>).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:for-each>
        </xsl:for-each>
    </xsl:template>


    <!-- relative tolerance for comparing numbers with their expected value (0.1 %) -->
    <xsl:variable name="convFactorTolerance" select="0.001"/>

    <!-- arguments: value, expected - the numbers to compare
         returns:   'true' if value is not a number or deviates from expected by more than $convFactorTolerance
                    relative to expected, empty string otherwise -->
    <xsl:template name="differsBeyondTolerance">
        <xsl:param name="value"/>
        <xsl:param name="expected"/>

        <xsl:variable name="v" select="number($value)"/>
        <xsl:variable name="e" select="number($expected)"/>

        <!-- XPath 1.0 has no abs(), so compare squares; NaN fails the self-equality test -->
        <xsl:if test="not($v=$v) or not($e=$e) or ($v - $e) * ($v - $e) &gt; $convFactorTolerance * $convFactorTolerance * $e * $e">
            <xsl:text>true</xsl:text>
        </xsl:if>
    </xsl:template>

    <!-- arguments: value    - the declared 'conversion factor to 1 kg' (string as declared)
                    expected - its expected value, e.g. the gross density
         returns:   'true' if value is not a number, is zero, or is neither the expected value rounded to the number of
                    decimals given in value, nor within $convFactorTolerance of it (the expected value may be rounded
                    itself); empty string otherwise.
                    E.g. 13.87 and 14 are accepted for a grammage of 13.8696, 13.8 is not. -->
    <xsl:template name="conversionFactorMismatch">
        <xsl:param name="value"/>
        <xsl:param name="expected"/>

        <xsl:variable name="s" select="normalize-space($value)"/>
        <xsl:variable name="v" select="number($s)"/>
        <xsl:variable name="e" select="number($expected)"/>

        <!-- half a unit in the last decimal place of the declared value, e.g. 0.005 for '0.07' (0.065 to 0.075 round
             to it), 0.5 for '2400';
             not applicable to exponent notation, which is compared with the relative tolerance only -->
        <xsl:variable name="decimals" select="string-length(substring-after($s, '.'))"/>
        <xsl:variable name="halfUnit">
            <xsl:choose>
                <xsl:when test="contains($s, 'E') or contains($s, 'e') or $decimals &gt; 20">0</xsl:when>
                <xsl:when test="$decimals = 0">0.5</xsl:when>
                <xsl:otherwise><xsl:value-of select="concat('0.', substring('00000000000000000000', 1, $decimals), '5')"/></xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
        <!-- allow for floating point noise at the rounding boundary -->
        <xsl:variable name="h" select="number($halfUnit) * 1.000001"/>

        <xsl:variable name="withinRounding" select="($v - $e) * ($v - $e) &lt;= $h * $h"/>
        <xsl:variable name="withinTolerance" select="($v - $e) * ($v - $e) &lt;= $convFactorTolerance * $convFactorTolerance * $e * $e"/>

        <!-- XPath 1.0 has no abs(), so compare squares; NaN fails the self-equality test -->
        <xsl:if test="not($v=$v) or not($e=$e) or $v=0 or not($withinRounding or $withinTolerance)">
            <xsl:text>true</xsl:text>
        </xsl:if>
    </xsl:template>


    <!-- checks the reference quantity (Bezugsgröße) of a process: the product of the amount of the reference exchange
         and the mean value of the reference flow property of the product flow
         arguments: refExchange - the reference exchange of the process
                    flow        - the product flow dataset -->
    <xsl:template name="checkReferenceQuantity">
        <xsl:param name="refExchange"/>
        <xsl:param name="flow"/>

        <xsl:if test="$flow">
            <xsl:variable name="flowName" select="$flow/flow:flowInformation/flow:dataSetInformation/flow:name/flow:baseName[1]"/>
            <xsl:variable name="refFlowProperty" select="$flow/flow:flowProperties/flow:flowProperty[@dataSetInternalID=$flow/flow:flowInformation/flow:quantitativeReference/flow:referenceToReferenceFlowProperty]"/>
            <xsl:variable name="amount" select="number($refExchange/process:meanAmount)"/>
            <xsl:variable name="meanValue" select="number($refFlowProperty/flow:meanValue)"/>
            <xsl:variable name="refQuantity" select="$amount * $meanValue"/>

            <!-- non-numeric amounts and mean values are reported by other checks -->
            <xsl:if test="$refQuantity=$refQuantity">
                <xsl:variable name="differsFrom1">
                    <xsl:call-template name="differsBeyondTolerance">
                        <xsl:with-param name="value" select="$refQuantity"/>
                        <xsl:with-param name="expected" select="1"/>
                    </xsl:call-template>
                </xsl:variable>
                <xsl:variable name="differsFrom1000">
                    <xsl:call-template name="differsBeyondTolerance">
                        <xsl:with-param name="value" select="$refQuantity"/>
                        <xsl:with-param name="expected" select="1000"/>
                    </xsl:call-template>
                </xsl:variable>
                <xsl:if test="$differsFrom1='true' and $differsFrom1000='true'">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">The declared reference quantity (Bezugsgröße) is <xsl:value-of select="$refQuantity"/> (amount <xsl:value-of select="$amount"/> of the reference flow multiplied by the mean value <xsl:value-of select="$meanValue"/> of the reference flow property of the product flow '<xsl:value-of select="$flowName"/>'), but expected values are 1 (e.g. 1 kg, 1 m³, 1 m²) or 1000 (e.g. 1000 kg).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>

                <!-- 'Mass': the conversion factor must be 1 for a reference quantity of 1 kg (if declared), and 0.001 for
                     1000 kg, where it is mandatory (OKW-153); other reference quantities are not checked here. For
                     'Volume', 'Area' and 'Length' it doesn't depend on the reference quantity and is checked for the flow. -->
                <xsl:variable name="matMLContent" select="$flow/flow:flowInformation/flow:dataSetInformation/common:other/matml:MatML_Doc"/>
                <xsl:variable name="convfactor" select="normalize-space($matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=$matMLContent/matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='conversion factor to 1 kg']]/@id]/matml:Data)"/>
                <xsl:if test="$refFlowProperty/flow:referenceToFlowPropertyDataSet/@refObjectId='93a60a56-a3c8-11da-a746-0800200b9a66' and ($differsFrom1!='true' or $differsFrom1000!='true')">
                    <xsl:variable name="expectedFactor">
                        <xsl:choose>
                            <xsl:when test="$differsFrom1!='true'">1</xsl:when>
                            <xsl:otherwise>0.001</xsl:otherwise>
                        </xsl:choose>
                    </xsl:variable>
                    <xsl:variable name="convfactorMismatch">
                        <xsl:call-template name="conversionFactorMismatch">
                            <xsl:with-param name="value" select="$convfactor"/>
                            <xsl:with-param name="expected" select="$expectedFactor"/>
                        </xsl:call-template>
                    </xsl:variable>
                    <xsl:choose>
                        <xsl:when test="$convfactor='' and $expectedFactor='0.001'">
                            <xsl:call-template name="validationEvent">
                                <xsl:with-param name="message">The reference quantity (Bezugsgröße) of the product flow '<xsl:value-of select="$flowName"/>' is 1000 kg, so its material property 'conversion factor to 1 kg' must be declared, with the value 0.001.</xsl:with-param>
                            </xsl:call-template>
                        </xsl:when>
                        <!-- a conversion factor that isn't a number is reported for the flow -->
                        <xsl:when test="$convfactor!='' and number($convfactor)=number($convfactor) and $convfactorMismatch='true'">
                            <xsl:call-template name="validationEvent">
                                <xsl:with-param name="message">The reference quantity (Bezugsgröße) of the product flow '<xsl:value-of select="$flowName"/>' is <xsl:value-of select="$refQuantity"/> kg, so the value of its material property 'conversion factor to 1 kg' (<xsl:value-of select="$convfactor"/>) must be <xsl:value-of select="$expectedFactor"/>.</xsl:with-param>
                            </xsl:call-template>
                        </xsl:when>
                    </xsl:choose>
                </xsl:if>
            </xsl:if>
        </xsl:if>
    </xsl:template>


    <!-- Check for negative values across all modules using the negativeValuesMatrix.
         Emits a warning whenever an epd:amount is negative and the matrix says 'no' for that
         indicator/module combination.  Covers both LCIA results and exchanges (resource use,
         waste, output-flow indicators).  Called only when EN 15804+A2 compliance is declared. -->
    <xsl:template name="checkNegativeValuesMatrix">
        <xsl:param name="originalDocument"/>
        <xsl:param name="negativeValuesMatrix"/>

        <!-- LCIA result indicators (GWP-*, ODP, AP, EP-*, POCP, ADP-*, WDP, PM, IRP, ETP-fw, HTP-*, SQP) -->
        <xsl:for-each select="$originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult">
            <xsl:variable name="refId" select="process:referenceToLCIAMethodDataSet/@refObjectId"/>
            <xsl:variable name="row" select="$negativeValuesMatrix[@uuid = $refId or @uuidEF31 = $refId]"/>
            <xsl:if test="$row">
                <xsl:for-each select="common:other/epd:amount[string-length(text()) != 0 and starts-with(., '-')]">
                    <xsl:variable name="module" select="@epd:module"/>
                    <xsl:if test="$row/@*[local-name() = $module] = 'no'">
                        <xsl:call-template name="validationEvent">
                            <xsl:with-param name="type" select="'warning'"/>
                            <xsl:with-param name="message">Negative value (<xsl:value-of select="."/>) for <xsl:value-of select="$row/@name"/> in module <xsl:value-of select="$module"/> – normally positive, please check.</xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
        </xsl:for-each>

        <!-- Exchange indicators (PERE/PERM/PERT, PENRE/PENRM/PENRT, SM, RSF, NRSF, FW, HWD, NHWD, RWD, CRU, MFR, MER, EEE, EET) -->
        <xsl:for-each select="$originalDocument/process:processDataSet/process:exchanges/process:exchange">
            <xsl:variable name="refId" select="process:referenceToFlowDataSet/@refObjectId"/>
            <xsl:variable name="row" select="$negativeValuesMatrix[@uuid = $refId or @uuidEF31 = $refId]"/>
            <xsl:if test="$row">
                <xsl:for-each select="common:other/epd:amount[string-length(text()) != 0 and starts-with(., '-')]">
                    <xsl:variable name="module" select="@epd:module"/>
                    <xsl:if test="$row/@*[local-name() = $module] = 'no'">
                        <xsl:call-template name="validationEvent">
                            <xsl:with-param name="type" select="'warning'"/>
                            <xsl:with-param name="message">Negative value (<xsl:value-of select="."/>) for <xsl:value-of select="$row/@name"/> in module <xsl:value-of select="$module"/> – normally positive, please check.</xsl:with-param>
                        </xsl:call-template>
                    </xsl:if>
                </xsl:for-each>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>


    <xsl:template name="checkFlowMaterialProperties">
        <xsl:variable name="matMLContent" select="/flow:flowDataSet/flow:flowInformation/flow:dataSetInformation/common:other/matml:MatML_Doc"/>

        <xsl:variable name="numberOfDeclaredProperties" select="count($matMLContent/matml:Metadata/matml:PropertyDetails)"/>

        <xsl:variable name="refFP" select="/flow:flowDataSet/flow:flowProperties/flow:flowProperty[@dataSetInternalID=/flow:flowDataSet/flow:flowInformation/flow:quantitativeReference/flow:referenceToReferenceFlowProperty]/flow:referenceToFlowPropertyDataSet/@refObjectId" />

        <!-- conversion factor to 1 kg value (empty string if not declared) -->
        <xsl:variable name="convfactor" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='conversion factor to 1 kg']]/@id]/matml:Data/text()"/>

        <!-- declared mean value of the reference flow property (e.g. 1 for 1 kg, 1000 for 1000 kg) -->
        <xsl:variable name="refFPMeanValue" select="/flow:flowDataSet/flow:flowProperties/flow:flowProperty[@dataSetInternalID=/flow:flowDataSet/flow:flowInformation/flow:quantitativeReference/flow:referenceToReferenceFlowProperty]/flow:meanValue"/>

        <!-- the mean value must be a number; if it is and the reference quantity can't be checked from the process
             (see checkReferenceQuantity), warn if it is neither 1 nor 1000 -->
        <xsl:choose>
            <xsl:when test="$refFPMeanValue and not(number($refFPMeanValue)=number($refFPMeanValue))">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">The mean value '<xsl:value-of select="$refFPMeanValue"/>' of the reference flow property is not a valid number.</xsl:with-param>
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="not($datasetLookupAvailable) and $refFPMeanValue and number($refFPMeanValue)!=1 and number($refFPMeanValue)!=1000">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="type" select="'warning'"/>
                    <xsl:with-param name="message">The declared reference quantity (Bezugsgröße) is <xsl:value-of select="$refFPMeanValue"/>, but expected values are 1 (e.g. 1 kg, 1 m³, 1 m²) or 1000 (e.g. 1000 kg).</xsl:with-param>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

        <!-- the conversion factor, if declared, must be a number -->
        <xsl:if test="normalize-space($convfactor)!='' and not(number($convfactor)=number($convfactor))">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">The value '<xsl:value-of select="normalize-space($convfactor)"/>' of the material property 'conversion factor to 1 kg' is not a valid number.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>

        <!-- any material properties declared? if reference flow property is "number of items", emit a warning, otherwise an error -->
        <xsl:choose>
            <xsl:when test="$numberOfDeclaredProperties=0 and $refFP!='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">No material properties are declared.</xsl:with-param>
                </xsl:call-template>
            </xsl:when>
            <xsl:when test="$numberOfDeclaredProperties=0 and $refFP='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">No material properties are declared.</xsl:with-param>
                    <xsl:with-param name="type" select="'warning'"/>
                </xsl:call-template>
            </xsl:when>
        </xsl:choose>

        <!-- required material properties per reference flow property, and the value of 'conversion factor to 1 kg'
             (OKW-153): it must match 'gross density' for 'Volume', 'grammage' for 'Area' and 'linear density' for
             'Length'; for 'Mass' it depends on the reference quantity and is checked from the process
             (see checkReferenceQuantity) -->
        <xsl:choose>
            <!-- Volume (m³) -->
            <xsl:when test="$refFP='93a60a56-a3c8-22da-a746-0800200c9a66'">
                <!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Volume', but required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
                <xsl:variable name="grossdensity" select="normalize-space($matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density']]/@id]/matml:Data)"/>
                <xsl:variable name="grossdensityMismatch">
                    <xsl:call-template name="conversionFactorMismatch">
                        <xsl:with-param name="value" select="$convfactor"/>
                        <xsl:with-param name="expected" select="$grossdensity"/>
                    </xsl:call-template>
                </xsl:variable>
                <!-- a conversion factor that isn't a number is reported above -->
                <xsl:if test="normalize-space($convfactor)!='' and number($convfactor)=number($convfactor) and $grossdensity!='' and $grossdensityMismatch='true'">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Volume' (m³), so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="normalize-space($convfactor)"/>) must match the value of the material property 'gross density' (<xsl:value-of select="$grossdensity"/>).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- Area (m²) -->
            <xsl:when test="$refFP='93a60a56-a3c8-19da-a746-0800200c9a66'">
                <!-- require grammage and thickness -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='grammage'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Area', but required material property 'grammage' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='layer thickness'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Area', but required material property 'layer thickness' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
                <xsl:variable name="grammage" select="normalize-space($matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='grammage']]/@id]/matml:Data)"/>
                <xsl:variable name="grammageMismatch">
                    <xsl:call-template name="conversionFactorMismatch">
                        <xsl:with-param name="value" select="$convfactor"/>
                        <xsl:with-param name="expected" select="$grammage"/>
                    </xsl:call-template>
                </xsl:variable>
                <!-- a conversion factor that isn't a number is reported above -->
                <xsl:if test="normalize-space($convfactor)!='' and number($convfactor)=number($convfactor) and $grammage!='' and $grammageMismatch='true'">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Area' (m²), so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="normalize-space($convfactor)"/>) must match the value of the material property 'grammage' (<xsl:value-of select="$grammage"/>).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- Length (m) -->
            <xsl:when test="$refFP='838aaa23-0117-11db-92e3-0800200c9a66'">
                <!-- require linear density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='linear density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Length', but required material property 'linear density' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
                <xsl:variable name="lineardensity" select="normalize-space($matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='linear density']]/@id]/matml:Data)"/>
                <xsl:variable name="lineardensityMismatch">
                    <xsl:call-template name="conversionFactorMismatch">
                        <xsl:with-param name="value" select="$convfactor"/>
                        <xsl:with-param name="expected" select="$lineardensity"/>
                    </xsl:call-template>
                </xsl:variable>
                <!-- a conversion factor that isn't a number is reported above -->
                <xsl:if test="normalize-space($convfactor)!='' and number($convfactor)=number($convfactor) and $lineardensity!='' and $lineardensityMismatch='true'">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="message">Reference flow property is 'Length' (m), so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="normalize-space($convfactor)"/>) must match the value of the material property 'linear density' (<xsl:value-of select="$lineardensity"/>).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- Mass -->
            <xsl:when test="$refFP='93a60a56-a3c8-11da-a746-0800200b9a66'">
                <!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Reference flow property is 'Mass', but required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- Number of items -->
            <xsl:when test="$refFP='01846770-4cfe-4a25-8ad9-919d8d378345'">
                <!-- require weight per piece -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='weight per piece'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Reference flow property is 'Number of items', but required material property 'weight per piece' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:when>
            <!-- other -->
            <xsl:otherwise>
                <!-- require gross density -->
                <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">Required material property 'gross density' is not declared.</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:otherwise>
        </xsl:choose>

    </xsl:template>
    

    <xsl:template name="checkFieldsPresence">

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyzàáâãäåæçèéêëìíîïðñòóôõöøùúûüýþÿžšœ', 'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖØÙÚÛÜÝÞŸŽŠŒ') = 'OEKOBAU.DAT']"/>
            <xsl:with-param name="elementDesc" select="'OEKOBAU.DAT categories'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologyDescriptionAndIncludedProcesses"/>
            <xsl:with-param name="elementDesc" select="'technology description'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologicalApplicability"/>
            <xsl:with-param name="elementDesc" select="'technical purpose'"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- TODO: exactly one default scenario per group -->
        <!--        <xsl:if test="count(process:processInformation/process:dataSetInformation/common:other/epd:scenarios/epd:scenario)>0">
            <xsl:call-template name="checkPresence">
                <xsl:with-param name="element" select="process:processInformation/process:dataSetInformation/common:other/epd:scenarios/epd:scenarinno[@epd:default='true']"/>
                <xsl:with-param name="elementDesc" select="'Exactly one default scenario per group'"/>
                <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
                <xsl:with-param name="messagePrefix"/>
            </xsl:call-template>
        </xsl:if>
-->

 <!--       <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:dateOfLastRevision"/>
            <xsl:with-param name="elementDesc" select="'date of last revision'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>
-->

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:referenceToPrecedingDataSetVersion"/>
            <xsl:with-param name="elementDesc" select="'reference to preceding version of dataset'"/>
            <xsl:with-param name="eventType" select="'warning'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:dataSetInformation/process:name/process:baseName[@xml:lang='en']"/>
            <xsl:with-param name="elementDesc" select="'name (in English)'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologicalApplicability[@xml:lang='en']"/>
            <xsl:with-param name="elementDesc" select="'technical purpose (in English)'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <!-- Publisher of the data set -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:other/epd2:referenceToPublisher[@refObjectId]"/>
            <xsl:with-param name="elementDesc" select="'publisher of the dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- data set generator/modeller -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:dataGenerator/common:referenceToPersonOrEntityGeneratingTheDataSet[@refObjectId]"/>
            <xsl:with-param name="elementDesc" select="'data set generator/modeller'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- Copyright -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:copyright"/>
            <xsl:with-param name="elementDesc" select="'copyright'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- License type -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:licenseType"/>
            <xsl:with-param name="elementDesc" select="'license type'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <!-- Access and use restrictions -->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:accessRestrictions"/>
            <xsl:with-param name="elementDesc" select="'access and use restrictions'"/>
            <xsl:with-param name="messagePrefix"/>
            <xsl:with-param name="nonEmptyStrict" select="'true'"/>
        </xsl:call-template>

        <xsl:apply-templates/>

    </xsl:template>

    <xsl:template match="*[local-name()='classificationInformation']" priority="1000"/>


    <!-- warns if A1-A3 GWP-biogenic is a number other than 0 but the product flow doesn't declare the flow property
         'Carbon content (biogenic)'
         arguments: gwpBiogenicUUID - UUID of the GWP-biogenic indicator
                    complianceLabel - compliance system, for the message
                    flow            - the product flow dataset -->
    <xsl:template name="checkGWPBiogenicCarbonContent">
        <xsl:param name="gwpBiogenicUUID"/>
        <xsl:param name="complianceLabel"/>
        <xsl:param name="flow"/>

        <!-- only amounts that are numbers count, so e.g. 'ND' is ignored; NaN fails the self-equality test -->
        <xsl:variable name="nonZeroAmounts" select="/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$gwpBiogenicUUID]/common:other/epd:amount[(@epd:module='A1-A3' or @epd:module='A1' or @epd:module='A2' or @epd:module='A3') and number(text())=number(text()) and number(text())!=0]"/>

        <xsl:if test="$nonZeroAmounts and not($flow/flow:flowProperties/flow:flowProperty/flow:referenceToFlowPropertyDataSet[@refObjectId='62e503ce-544a-4599-b2ad-bcea15a7bf20'])">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="type" select="'warning'"/>
                <xsl:with-param name="message">A1-A3 GWP-biogenic is declared as non-zero (<xsl:value-of select="$complianceLabel"/>), but the product flow '<xsl:value-of select="$flow/flow:flowInformation/flow:dataSetInformation/flow:name/flow:baseName[1]"/>' does not declare the flow property 'Carbon content (biogenic)'. It may only be omitted if the mass of biogenic-carbon-containing materials in the product is less than 5 % of the mass of the product (EN 15804+A2, 7.2.4).</xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

</xsl:stylesheet>
