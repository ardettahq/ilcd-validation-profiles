<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:process="http://lca.jrc.it/ILCD/Process"
                xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013">

    <xsl:import href="validate-common-1.5.xsl"/>

    <xsl:output indent="no" method="text"/>

    <xsl:variable name="fancyMessages" select="false()"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="process:processDataSet">
       <xsl:call-template name="checkIndicatorPresence"/>

       <xsl:call-template name="checkMandatoryModules"/>

       <xsl:call-template name="checkLCIAIndicatorUnits"/>

       <xsl:call-template name="checkPresence">
          <xsl:with-param name="element"
            select="/process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = 'c0016b33-8cf7-415c-ac6e-deba0d21440d']"/>
          <xsl:with-param name="elementDesc" select="'compliance to 15804+A2 compliance system'"/>
          <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
          <xsl:with-param name="messagePrefix"/>
       </xsl:call-template>

    </xsl:template>
   
   
   <!-- check for mandatory modules -->	
	<xsl:variable name="EF30LCIAIndicatorsLiteral">
	    <LCIAIndicator name="AP" unit="42e089ac-92bf-4bf2-8ca1-5fc40d18f2ed">b5c611c6-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="GWP-total" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1">6a37f984-a4b3-458a-a20a-64418c145fa2</LCIAIndicator>
	    <LCIAIndicator name="GWP-biogenic" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1">2356e1ab-0185-4db5-86e5-16de51c7485c</LCIAIndicator>
	    <LCIAIndicator name="GWP-fossil" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1">5f635281-343e-44fb-83df-1971b155e6b6</LCIAIndicator>
	    <LCIAIndicator name="GWP-luluc" unit="1ebf3012-d0db-4de2-aefd-ef30cedb0be1" optional="true">4331bbdb-978a-490d-8707-eeb047f01a55</LCIAIndicator>
	    <LCIAIndicator name="ETP-fw" unit="aa959ded-f1eb-4efb-9c5c-2d60be36b3e6" optional="true">ee1082d1-b0f7-43ca-a1f0-21e2a4a74511</LCIAIndicator>
	    <LCIAIndicator name="PM" unit="3883559b-648f-4afc-8ba2-0bd24f3affa3" optional="true">b5c602c6-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="EP-marine" unit="d05bb823-ecdf-4686-8c40-bf1d9257859f">b5c619fa-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="EP-freshwater" unit="0429039d-a61d-4590-ba67-aa4a20a810a1">b53ec18f-7377-4ad3-86eb-cc3f4f276b2b</LCIAIndicator>
	    <LCIAIndicator name="EP-terrestrial" unit="71b4d617-0ec9-4d3f-b65e-e438940c2401">b5c614d2-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="HTP-c" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true">2299222a-bbd8-474f-9d4f-4dd1f18aea7c</LCIAIndicator>
	    <LCIAIndicator name="HTP-nc" unit="d4c9523e-2d7e-49fd-8469-998f547d3a70" optional="true">3af763a5-b7a1-48c9-9cee-1f223481fcef</LCIAIndicator>
	    <LCIAIndicator name="IRP" unit="456b05bf-1415-44a9-9993-02452f554c09" optional="true">b5c632be-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="SQP" unit="f130951c-e67f-4f7f-8dd4-665de3974e18" optional="true">b2ad6890-c78d-11e6-9d9d-cec0c932ce01</LCIAIndicator>
	    <LCIAIndicator name="ODP" unit="d9e957c9-7309-4474-bf3a-7777df6c4e5b">b5c629d6-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="POCP" unit="d27c25f8-fbc1-44c6-b47b-4adbae4199c6">b5c610fe-def3-11e6-bf01-fe55135034f3</LCIAIndicator>
	    <LCIAIndicator name="ADP-f" unit="93a60a57-a3c8-11da-a746-0800200c9a66">b2ad6110-c78d-11e6-9d9d-cec0c932ce01</LCIAIndicator>
	    <LCIAIndicator name="ADP-mm" unit="54ccd2d9-a32a-4fc2-923d-f2c8c93e89d4">b2ad6494-c78d-11e6-9d9d-cec0c932ce01</LCIAIndicator>
	    <LCIAIndicator name="WDP" unit="6ae2df01-888e-46c8-b17d-49fa3869b476">b2ad66ce-c78d-11e6-9d9d-cec0c932ce01</LCIAIndicator>
	</xsl:variable>

    <xsl:variable name="EF30LCIAIndicators"
                  select="document('')//xsl:variable[@name='EF30LCIAIndicatorsLiteral']/*[not(@optional='true')]" />

    <xsl:variable name="EF30LCIAIndicatorsInclOptional"
                  select="document('')//xsl:variable[@name='EF30LCIAIndicatorsLiteral']/*" />


    <!-- A1-A3 (or A1, A2 and A3), (C1, C2, C3 or C4) and D are mandatory -->
    <xsl:template name="checkMandatoryModules">
        <xsl:variable name="originalDocument" select="/" />

        <xsl:for-each select="$EF30LCIAIndicators">
            <xsl:variable name="currentIndicatorUUID" select="./text()"/>
            <xsl:variable name="countA1toA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1-A3' and string-length(text())!=0])"/>
            <xsl:variable name="countA1" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1' and string-length(text())!=0])"/>
            <xsl:variable name="countA2" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A2' and string-length(text())!=0])"/>
            <xsl:variable name="countA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A3' and string-length(text())!=0])"/>
            <xsl:variable name="countC1" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C1' and string-length(text())!=0])"/>
            <xsl:variable name="countC2" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C2' and string-length(text())!=0])"/>
            <xsl:variable name="countC3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C3' and string-length(text())!=0])"/>
            <xsl:variable name="countC4" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='C4' and string-length(text())!=0])"/>
            <xsl:variable name="countD" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='D' and string-length(text())!=0])"/>

            <!-- make an exception for generic datasets in specific OEKOBAUDAT categories that only model usage, EoL, energy&transport services -->
            <xsl:variable name="makeException">
                <xsl:choose>
                    <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']">
                        <xsl:choose>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='9']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='100']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='1' and @classId='8.6']">
                                <xsl:value-of select="'true'"/>
                            </xsl:when>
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

            <xsl:if test="$makeException='false' and $countA1toA3=0 and ($countA1 + $countA2 + $countA3 != 3)">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">mandatory module A1-A3 has not been declared for indicator <xsl:value-of select="./@name"/></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
            <xsl:if test="$makeException='false' and ($countC1 + $countC2 + $countC3 + $countC4 = 0)">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">mandatory module C has not been declared for indicator <xsl:value-of select="./@name"/></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
            <xsl:if test="$makeException='false' and $countD=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">mandatory module D has not been declared for indicator <xsl:value-of select="./@name"/></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>


    <!-- check correct units for LCIA indicators -->
    <xsl:template name="checkLCIAIndicatorUnits">
        <xsl:variable name="originalDocument" select="/" />

        <xsl:for-each select="$originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult">
            <xsl:variable name="currentIndicatorUUID" select="process:referenceToLCIAMethodDataSet/@refObjectId"/>
            <xsl:variable name="currentIndicatorUnit" select="common:other/epd:referenceToUnitGroupDataSet/@refObjectId"/>
            <xsl:variable name="expectedIndicatorUnit" select="$EF30LCIAIndicatorsInclOptional[text()=$currentIndicatorUUID]/@unit"/>
            <xsl:variable name="expectedIndicatorName" select="$EF30LCIAIndicatorsInclOptional[text()=$currentIndicatorUUID]/@name"/>

            <xsl:if test="$expectedIndicatorUnit!='' and not($expectedIndicatorUnit=$currentIndicatorUnit)">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">Found unit group UUID <xsl:value-of select="$currentIndicatorUnit"/> on indicator <xsl:value-of
                            select="$expectedIndicatorName"/> <xsl:text> </xsl:text> <xsl:value-of
                            select="$currentIndicatorUUID"/> but expected <xsl:value-of select="$expectedIndicatorUnit"/>.</xsl:with-param>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>


    <!-- check presence of LCI and LCIA indicators -->
    <xsl:template name="checkIndicatorPresence">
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
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'d7fe48a5-4103-49c8-9aae-b0b5dfdbd6ae'"/>
         <xsl:with-param name="name" select="'MFR'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'59a9181c-3aaf-46ee-8b13-2b3723b6e447'"/>
         <xsl:with-param name="name" select="'MER'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'4da0c987-2b76-40d6-9e9e-82a017aaaf29'"/>
         <xsl:with-param name="name" select="'EEE'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIIndicator">
         <xsl:with-param name="uuid" select="'98daf38a-7a79-46d3-9a37-2b7bd0955810'"/>
         <xsl:with-param name="name" select="'EET'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>

      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c611c6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'AP'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'6a37f984-a4b3-458a-a20a-64418c145fa2'"/>
         <xsl:with-param name="name" select="'GWP-total'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'2356e1ab-0185-4db5-86e5-16de51c7485c'"/>
         <xsl:with-param name="name" select="'GWP-b'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'5f635281-343e-44fb-83df-1971b155e6b6'"/>
         <xsl:with-param name="name" select="'GWP-f'"/>
      </xsl:call-template>
      <!-- may be omitted acc. to standard -->
<!--      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'4331bbdb-978a-490d-8707-eeb047f01a55'"/>
         <xsl:with-param name="name" select="'GWP-luluc'"/>
      </xsl:call-template>-->
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c619fa-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'EP-m'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c614d2-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'EP-T'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b53ec18f-7377-4ad3-86eb-cc3f4f276b2b'"/>
         <xsl:with-param name="name" select="'EP-fw'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c629d6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'ODP'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c610fe-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'POCP'"/>
         <xsl:with-param name="negativeAllowed" select="true()"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b2ad6110-c78d-11e6-9d9d-cec0c932ce01'"/>
         <xsl:with-param name="name" select="'ADP-f'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b2ad6494-c78d-11e6-9d9d-cec0c932ce01'"/>
         <xsl:with-param name="name" select="'ADP-mm'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b2ad66ce-c78d-11e6-9d9d-cec0c932ce01'"/>
         <xsl:with-param name="name" select="'WDP'"/>
      </xsl:call-template>

      <!-- these are optional, will not be checked -->
<!--  <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'ee1082d1-b0f7-43ca-a1f0-21e2a4a74511'"/>
         <xsl:with-param name="name" select="'ETP-fw'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c602c6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'PM'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c632be-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'IR'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'2299222a-bbd8-474f-9d4f-4dd1f18aea7c'"/>
         <xsl:with-param name="name" select="'HTP-c'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'3af763a5-b7a1-48c9-9cee-1f223481fcef'"/>
         <xsl:with-param name="name" select="'HTP-nc'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b2ad6890-c78d-11e6-9d9d-cec0c932ce01'"/>
         <xsl:with-param name="name" select="'SQP'"/>
      </xsl:call-template>
-->   
   </xsl:template>

    <xsl:template name="checkLCIIndicator">
        <xsl:param name="uuid"/>
        <xsl:param name="name"/>
        <xsl:param name="negativeAllowed" select="'false'"/>
        <xsl:if test="count(process:exchanges/process:exchange/process:referenceToFlowDataSet[@refObjectId = $uuid]) = 0">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">LCI indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>) is not declared.</xsl:with-param>
            </xsl:call-template>               
        </xsl:if>
        <xsl:for-each select="process:exchanges/process:exchange[process:referenceToFlowDataSet/@refObjectId = $uuid]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
            <xsl:if test="$negativeAllowed!='true' and starts-with(., '-')">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="type" select="'warning'"/>
                    <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCI indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>).</xsl:with-param>
                </xsl:call-template>               
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

    <xsl:template name="checkLCIAIndicator">
        <xsl:param name="uuid"/>
        <xsl:param name="name"/>
        <xsl:param name="negativeAllowed" select="false()"/>
        <xsl:if test="count(process:LCIAResults/process:LCIAResult/process:referenceToLCIAMethodDataSet[@refObjectId = $uuid]) = 0">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">LCIA indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>) is not declared.</xsl:with-param>
            </xsl:call-template>               
        </xsl:if>
        <xsl:for-each select="process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId = $uuid]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
            <xsl:if test="$negativeAllowed!='true' and starts-with(., '-')">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="type" select="'warning'"/>
                    <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCIA indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>).</xsl:with-param>
                </xsl:call-template>               
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
