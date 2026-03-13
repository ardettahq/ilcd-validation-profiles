<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013">

    <xsl:import href="validate-common-1.5.xsl"/>

    <xsl:output indent="no" method="text"/>

    <xsl:variable name="fancyMessages" select="false()"/>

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
        <LCIAIndicator name="GWP" uuid="77e416eb-a363-4258-a04e-171d843a6460" version="" unit="77e416eb-a363-4258-a04e-171d843a6460" negativeAllowed="true"/>
        <LCIAIndicator name="EP" uuid="f58827d0-b407-4ec6-be75-8b69efb98a0f" version="" unit="f58827d0-b407-4ec6-be75-8b69efb98a0f"/>
        <LCIAIndicator name="ODP" uuid="06dcd26f-025f-401a-a7c1-5e457eb54637" version="" unit="06dcd26f-025f-401a-a7c1-5e457eb54637"/>
        <LCIAIndicator name="POCP" uuid="f58827d0-b407-4ec6-be75-8b69efb98a0f" version="" unit="f58827d0-b407-4ec6-be75-8b69efb98a0f" negativeAllowed="true"/>
        <LCIAIndicator name="ADPE" uuid="f7c73bb9-ab1a-4249-9c6d-379a0de6f67e" version="" unit="54ccd2d9-a32a-4fc2-923d-f2c8c93e89d4"/>
        <LCIAIndicator name="ADPF" uuid="804ebcdf-309d-4098-8ed8-fdaf2f389981" version="" unit="93a60a57-a3c8-11da-a746-0800200c9a66"/>
    </xsl:variable>

    <xsl:variable name="A2EF30LCIAIndicatorsLiteral">
        <LCIAIndicator name="AP" uuid="b5c611c6-def3-11e6-bf01-fe55135034f3" version="01.03.009" unit="42e089ac-92bf-4bf2-8ca1-5fc40d18f2ed"/>
        <LCIAIndicator name="GWP-total" uuid="6a37f984-a4b3-458a-a20a-64418c145fa2" version="04.00.016" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" negativeAllowed="true"/>
        <LCIAIndicator name="GWP-biogenic" uuid="2356e1ab-0185-4db5-86e5-16de51c7485c" version="01.00.005" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" negativeAllowed="true"/>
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
        <LCIAIndicator name="POCP" uuid="b5c610fe-def3-11e6-bf01-fe55135034f3" version="02.00.013" unit="d27c25f8-fbc1-44c6-b47b-4adbae4199c6" negativeAllowed="true"/>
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
        <LCIAIndicator name="HTP-c" uuid="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" version="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
        <LCIAIndicator name="HTP-nc" uuid="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" version="2299222a-bbd8-474f-9d4f-4dd1f18aea7c" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true"/>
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

    <xsl:variable name="A2EF30LCIAIndicatorsInclOptional"
                  select="document('')//xsl:variable[@name='A2EF30LCIAIndicatorsLiteral']/*" />

    <xsl:variable name="A2EF31LCIAIndicators"
                  select="document('')//xsl:variable[@name='A2EF31LCIAIndicatorsLiteral']/*[not(@optional='true')]" />

    <xsl:variable name="A2EF31LCIAIndicatorsInclOptional"
                  select="document('')//xsl:variable[@name='A2EF31LCIAIndicatorsLiteral']/*" />


    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="process:processDataSet">
        <xsl:call-template name="checkLCIIndicatorPresence"/>

        <!-- EN 15804+A1 -->
        <xsl:if test="$complianceA1_declared!=0">
            <xsl:call-template name="checkMandatoryLCIAIndicators">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A1LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A1'"/>
            </xsl:call-template>

            <xsl:call-template name="checkMandatoryModules">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A1LCIAIndicators"/>
                <xsl:with-param name="isA1" select="'true'"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A1'"/>
            </xsl:call-template>
        </xsl:if>

        <!-- EN 15804+A2 (EF 3.0) -->
        <xsl:if test="$complianceA2_EF30_declared!=0">
            <xsl:call-template name="checkMandatoryLCIAIndicators">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF30LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.0'"/>
            </xsl:call-template>

            <xsl:call-template name="checkMandatoryModules">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF30LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.0'"/>
            </xsl:call-template>

            <xsl:call-template name="checkLCIAIndicatorUnits">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF30LCIAIndicatorsInclOptional"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.0'"/>
            </xsl:call-template>
        </xsl:if>

        <!-- EN 15804+A2 (EF 3.1) -->
        <xsl:if test="$complianceA2_EF31_declared!=0">
            <xsl:call-template name="checkMandatoryLCIAIndicators">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF31LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.1'"/>
            </xsl:call-template>

            <xsl:call-template name="checkMandatoryModules">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF31LCIAIndicators"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.1'"/>
            </xsl:call-template>

            <xsl:call-template name="checkLCIAIndicatorUnits">
                <xsl:with-param name="originalDocument" select="/"/>
                <xsl:with-param name="indicatorsList" select="$A2EF31LCIAIndicatorsInclOptional"/>
                <xsl:with-param name="checkingFor" select="'EN15804+A2 EF3.1'"/>
            </xsl:call-template>
        </xsl:if>

        <!-- check for compliance declaration of A1, A2(EF 3.0) or A2 (EF 3.1) -->
        <xsl:call-template name="checkPresence">
          <xsl:with-param name="element"
            select="/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = $Compliance_15804_A2_EF30 or @refObjectId = $Compliance_15804_A2_EF31 or @refObjectId = $Compliance_15804_A1]"/>
          <xsl:with-param name="elementDesc" select="'compliance to 15804+A1 or 15804+A2 (EF 3.0 or 3.1) compliance system'"/>
          <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
          <xsl:with-param name="messagePrefix"/>
       </xsl:call-template>

    </xsl:template>


    <!-- A1-A3 (or A1, A2 and A3), (C1, C2, C3 or C4) and D are mandatory -->
    <xsl:template name="checkMandatoryModules">
        <xsl:param name="originalDocument" />
        <xsl:param name="indicatorsList" />
        <xsl:param name="isA1" select="'false'" />
        <xsl:param name="checkingFor"/>

        <xsl:for-each select="$indicatorsList">
            <xsl:variable name="currentIndicatorUUID" select="./@uuid"/>
            <xsl:variable name="countA1toA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1-A3' and string-length(text())!=0])"/>
            <xsl:variable name="countA1" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1' and string-length(text())!=0])"/>
            <xsl:variable name="countA2" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A2' and string-length(text())!=0])"/>
            <xsl:variable name="countA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A3' and string-length(text())!=0])"/>
            <xsl:variable name="countC1" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C1' and string-length(text())!=0])"/>
            <xsl:variable name="countC2" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C2' and string-length(text())!=0])"/>
            <xsl:variable name="countC3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C3' and string-length(text())!=0])"/>
            <xsl:variable name="countC4" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C4' and string-length(text())!=0])"/>
            <xsl:variable name="countD" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='D' and string-length(text())!=0])"/>

            <!-- make an exception for generic datasets in specific OEKOBAUDAT categories that only model usage, EoL, energy&transport services
                 as well as EN15804+A1 -->
            <xsl:variable name="makeException">
                <xsl:choose>
                    <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']">
                        <xsl:choose>
                            <!-- 9 "Sonstige" -->
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='9']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <!-- 100 "EoL" -->
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='100']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <!-- 8.6 "Gebäudetechnik/Nutzung" -->
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='1' and @classId='8.6']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <!-- 9.2.05 "Sonstige/Energieträger beim Verbraucher/Strom" -->
                            <xsl:when test="starts-with($originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:name/process:baseName[@xml:lang='de'], 'Strom') and $originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='2' and @classId='9.2.05']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:value-of select="'false'"/>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="'false'"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <!-- A1-A3: error (no type param), with custom composite count check -->
            <xsl:if test="$makeException='false' and $countA1toA3=0 and ($countA1 + $countA2 + $countA3 != 3)">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">
                        <xsl:text>Mandatory module A1-A3 (or A1, A2, A3) is not declared for indicator </xsl:text>
                        <xsl:value-of select="./@name"/>
                        <xsl:text> (</xsl:text>
                        <xsl:value-of select="$checkingFor"/>
                        <xsl:text>).</xsl:text>
                    </xsl:with-param>
                </xsl:call-template>
            </xsl:if>

            <!-- C1 through C4: warnings -->
            <xsl:if test="$makeException='false'">
                <xsl:call-template name="checkMissingModule">
                    <xsl:with-param name="moduleName" select="'C1'"/>
                    <xsl:with-param name="count" select="$countC1"/>
                    <xsl:with-param name="indicatorName" select="./@name"/>
                    <xsl:with-param name="checkingFor" select="$checkingFor"/>
                </xsl:call-template>
                <xsl:call-template name="checkMissingModule">
                    <xsl:with-param name="moduleName" select="'C2'"/>
                    <xsl:with-param name="count" select="$countC2"/>
                    <xsl:with-param name="indicatorName" select="./@name"/>
                    <xsl:with-param name="checkingFor" select="$checkingFor"/>
                </xsl:call-template>
                <xsl:call-template name="checkMissingModule">
                    <xsl:with-param name="moduleName" select="'C3'"/>
                    <xsl:with-param name="count" select="$countC3"/>
                    <xsl:with-param name="indicatorName" select="./@name"/>
                    <xsl:with-param name="checkingFor" select="$checkingFor"/>
                </xsl:call-template>
                <xsl:call-template name="checkMissingModule">
                    <xsl:with-param name="moduleName" select="'C4'"/>
                    <xsl:with-param name="count" select="$countC4"/>
                    <xsl:with-param name="indicatorName" select="./@name"/>
                    <xsl:with-param name="checkingFor" select="$checkingFor"/>
                </xsl:call-template>

                <!-- D: warning with extra condition -->
                <xsl:call-template name="checkMissingModule">
                    <xsl:with-param name="moduleName" select="'D'"/>
                    <xsl:with-param name="count" select="$countD"/>
                    <xsl:with-param name="indicatorName" select="./@name"/>
                    <xsl:with-param name="checkingFor" select="$checkingFor"/>
                    <xsl:with-param name="extraCondition" select="$isA1 != 'true'"/>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>

    <!-- construct missing-module warnings -->
    <xsl:template name="checkMissingModule">
        <xsl:param name="moduleName"/>
        <xsl:param name="count"/>
        <xsl:param name="type" select="'warning'"/>
        <xsl:param name="indicatorName"/>
        <xsl:param name="checkingFor"/>
        <xsl:param name="extraCondition" select="true()"/>

        <xsl:if test="$extraCondition and $count = 0">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="type" select="$type"/>
                <xsl:with-param name="message">
                    <xsl:text>Module </xsl:text>
                    <xsl:value-of select="$moduleName"/>
                    <xsl:text> is not declared for indicator </xsl:text>
                    <xsl:value-of select="$indicatorName"/>
                    <xsl:text> (</xsl:text>
                    <xsl:value-of select="$checkingFor"/>
                    <xsl:text>). This module is mandatory unless the applicable PCR explicitly permits its omission.</xsl:text>
                </xsl:with-param>
            </xsl:call-template>
        </xsl:if>
    </xsl:template>

    <!-- check correct units for LCIA indicators -->
    <xsl:template name="checkLCIAIndicatorUnits">
        <xsl:param name="originalDocument" />
        <xsl:param name="indicatorsList" /> <!-- including optional ones -->
        <xsl:param name="checkingFor" />

        <xsl:for-each select="$originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult">
            <xsl:variable name="currentIndicatorUUID" select="process:referenceToLCIAMethodDataSet/@refObjectId"/>
            <xsl:variable name="currentIndicatorUnit" select="common:other/epd:referenceToUnitGroupDataSet/@refObjectId"/>
            <xsl:variable name="expectedIndicatorUnit" select="$indicatorsList[text()=$currentIndicatorUUID]/@unit"/>
            <xsl:variable name="expectedIndicatorName" select="$indicatorsList[text()=$currentIndicatorUUID]/@name"/>

            <xsl:if test="$expectedIndicatorUnit!='' and not($expectedIndicatorUnit=$currentIndicatorUnit)">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Found unit group UUID <xsl:value-of select="$currentIndicatorUnit"/> on indicator <xsl:value-of
                            select="$expectedIndicatorName"/> <xsl:text> </xsl:text> <xsl:value-of
                            select="$currentIndicatorUUID"/> but expected <xsl:value-of select="$expectedIndicatorUnit"/> (<xsl:value-of select="$checkingFor"/>).</xsl:with-param>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>

    <xsl:template name="checkMandatoryLCIAIndicators">
        <xsl:param name="originalDocument" />
        <xsl:param name="indicatorsList" />
        <xsl:param name="checkingFor" />

        <xsl:for-each select="$indicatorsList">
            <xsl:variable name="expectedIndicatorUUID" select="./@uuid"/>
            <xsl:variable name="expectedIndicatorVersion" select="./@version"/>
            <xsl:variable name="expectedIndicatorName" select="./@name"/>
            <xsl:variable name="expectedIndicatorNegativeAllowed" select="./@negativeAllowed"/>
            <xsl:variable name="count" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$expectedIndicatorUUID]/common:other/epd:amount[string-length(text())!=0])"/>

            <xsl:if test="$count=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Mandatory LCIA indicator <xsl:value-of select="$expectedIndicatorName"/> is not declared (<xsl:value-of select="$expectedIndicatorUUID"/>, <xsl:value-of select="$checkingFor"/>).</xsl:with-param>
                </xsl:call-template>
            </xsl:if>

            <!-- this check will be suspended until a set of commonly agreed rules what may be negative is agreed upon
            <xsl:for-each select="process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId = $expectedIndicatorUUID]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
                <xsl:if test="$expectedIndicatorNegativeAllowed!='true' and starts-with(., '-')">
                    <xsl:call-template name="validationEvent">
                        <xsl:with-param name="type" select="'warning'"/>
                        <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCIA indicator <xsl:value-of select="$expectedIndicatorName"/> (<xsl:value-of select="$expectedIndicatorUUID"/>, <xsl:value-of select="$checkingFor"/>).</xsl:with-param>
                    </xsl:call-template>
                </xsl:if>
            </xsl:for-each>
            -->

        </xsl:for-each>
    </xsl:template>


    <!-- check presence of LCI indicators -->
    <xsl:template name="checkLCIIndicatorPresence">
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'20f32be5-0398-4288-9b6d-accddd195317'"/>
         <xsl:with-param name="name" select="'PERE'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'fb3ec0de-548d-4508-aea5-00b73bf6f702'"/>
         <xsl:with-param name="name" select="'PERM'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'53f97275-fa8a-4cdd-9024-65936002acd0'"/>
         <xsl:with-param name="name" select="'PERT'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'ac857178-2b45-46ec-892a-a9a4332f0372'"/>
         <xsl:with-param name="name" select="'PENRE'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'1421caa0-679d-4bf4-b282-0eb850ccae27'"/>
         <xsl:with-param name="name" select="'PENRM'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'06159210-646b-4c8d-8583-da9b3b95a6c1'"/>
         <xsl:with-param name="name" select="'PENRT'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'c6a1f35f-2d09-4f54-8dfb-97e502e1ce92'"/>
         <xsl:with-param name="name" select="'SM'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'64333088-a55f-4aa2-9a31-c10b07816787'"/>
         <xsl:with-param name="name" select="'RSF'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'89def144-d39a-4287-b86f-efde453ddcb2'"/>
         <xsl:with-param name="name" select="'NRSF'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'3cf952c8-f3a4-461d-8c96-96456ca62246'"/>
         <xsl:with-param name="name" select="'FW'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'430f9e0f-59b2-46a0-8e0d-55e0e84948fc'"/>
         <xsl:with-param name="name" select="'HWD'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'b29ef66b-e286-4afa-949f-62f1a7b4d7fa'"/>
         <xsl:with-param name="name" select="'NHWD'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'3449546e-52ad-4b39-b809-9fb77cea8ff6'"/>
         <xsl:with-param name="name" select="'RWD'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'a2b32f97-3fc7-4af2-b209-525bc6426f33'"/>
         <xsl:with-param name="name" select="'CRU'"/>
         <xsl:with-param name="negativeAllowed" select="'true'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'d7fe48a5-4103-49c8-9aae-b0b5dfdbd6ae'"/>
         <xsl:with-param name="name" select="'MFR'"/>
         <xsl:with-param name="negativeAllowed" select="'true'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'59a9181c-3aaf-46ee-8b13-2b3723b6e447'"/>
         <xsl:with-param name="name" select="'MER'"/>
         <xsl:with-param name="negativeAllowed" select="'true'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'4da0c987-2b76-40d6-9e9e-82a017aaaf29'"/>
         <xsl:with-param name="name" select="'EEE'"/>
         <xsl:with-param name="negativeAllowed" select="'true'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'98daf38a-7a79-46d3-9a37-2b7bd0955810'"/>
         <xsl:with-param name="name" select="'EET'"/>
         <xsl:with-param name="negativeAllowed" select="'true'"/>
      </xsl:call-template>
   </xsl:template>

    <xsl:template name="checkLCIIndicator">
        <xsl:param name="uuid"/>
        <xsl:param name="name"/>
        <xsl:param name="negativeAllowed" select="'false'"/>
        <xsl:if test="count(process:exchanges/process:exchange/process:referenceToFlowDataSet[@refObjectId = $uuid]) = 0">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">Mandatory LCI indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>) is not declared.</xsl:with-param>
            </xsl:call-template>
        </xsl:if>
        <!-- this check will be suspended until a set of commonly agreed rules what may be negative is agreed upon
        <xsl:for-each select="process:exchanges/process:exchange[process:referenceToFlowDataSet/@refObjectId = $uuid]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
            <xsl:if test="$negativeAllowed!='true' and starts-with(., '-')">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="type" select="'warning'"/>
                    <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCI indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>).</xsl:with-param>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each> -->
</xsl:template>

</xsl:stylesheet>
