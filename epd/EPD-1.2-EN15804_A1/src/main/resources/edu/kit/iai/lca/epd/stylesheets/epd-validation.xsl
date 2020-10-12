<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common" xmlns:categories="http://lca.jrc.it/ILCD/Categories"
    xmlns:locations="http://lca.jrc.it/ILCD/Locations" xmlns:lciamethodologies="http://lca.jrc.it/ILCD/LCIAMethodologies" xmlns:process="http://lca.jrc.it/ILCD/Process"
    xmlns:lciamethod="http://lca.jrc.it/ILCD/LCIAMethod" xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:flowproperty="http://lca.jrc.it/ILCD/FlowProperty"
    xmlns:unitgroup="http://lca.jrc.it/ILCD/UnitGroup" xmlns:source="http://lca.jrc.it/ILCD/Source" xmlns:contact="http://lca.jrc.it/ILCD/Contact"
    xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013" xmlns:matml="http://www.matml.org/">

    <xsl:import href="validate-common-1.0.xsl"/>

    <xsl:output indent="no" method="text"/>

    <xsl:variable name="fancyMessages" select="false()"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>


    <xsl:template match="process:processDataSet">
       <xsl:call-template name="checkIndicatorPresence"/>
       
       <xsl:call-template name="checkPresence">
          <xsl:with-param name="element"
             select="process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = 'b00f9ec0-7874-11e3-981f-0800200c9a66']"/>
          <xsl:with-param name="elementDesc" select="'compliance to 15804 compliance system'"/>
          <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
          <xsl:with-param name="messagePrefix"/>
       </xsl:call-template>
       
    </xsl:template>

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
            <xsl:with-param name="uuid" select="'77e416eb-a363-4258-a04e-171d843a6460'"/>
            <xsl:with-param name="name" select="'GWP'"/>
            <xsl:with-param name="negativeAllowed" select="true()"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'06dcd26f-025f-401a-a7c1-5e457eb54637'"/>
            <xsl:with-param name="name" select="'ODP'"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'b4274add-93b7-4905-a5e4-2e878c4e4216'"/>
            <xsl:with-param name="name" select="'AP'"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'f58827d0-b407-4ec6-be75-8b69efb98a0f'"/>
            <xsl:with-param name="name" select="'EP'"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'1e84a202-dae6-42aa-9e9d-71ea48b8be00'"/>
            <xsl:with-param name="name" select="'POCP'"/>
            <xsl:with-param name="negativeAllowed" select="true()"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'f7c73bb9-ab1a-4249-9c6d-379a0de6f67e'"/>
            <xsl:with-param name="name" select="'ADPE'"/>
        </xsl:call-template>
        <xsl:call-template name="checkLCIAIndicator">
            <xsl:with-param name="uuid" select="'804ebcdf-309d-4098-8ed8-fdaf2f389981'"/>
            <xsl:with-param name="name" select="'ADPF'"/>
        </xsl:call-template>
    </xsl:template>

    <xsl:template name="checkLCIIndicator">
        <xsl:param name="uuid"/>
        <xsl:param name="name"/>
        <xsl:param name="negativeAllowed" select="false()"/>
        <xsl:if test="count(process:exchanges/process:exchange/process:referenceToFlowDataSet[@refObjectId = $uuid]) = 0">
            <xsl:call-template name="validationEvent">
                <xsl:with-param name="message">LCI indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>) is not declared.</xsl:with-param>
            </xsl:call-template>               
        </xsl:if>
        <xsl:for-each select="process:exchanges/process:exchange[process:referenceToFlowDataSet/@refObjectId = $uuid]/common:other/epd:amount[@epd:module='A1' or @epd:module='A2' or @epd:module='A3' or @epd:module='A1-A3']">
            <xsl:if test="$negativeAllowed!='true' and starts-with(., '-')">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="type" select="'warning'"></xsl:with-param>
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
                    <xsl:with-param name="type" select="'warning'"></xsl:with-param>
                    <xsl:with-param name="message">A forbidden negative value (<xsl:value-of select="."/>) is declared for module <xsl:value-of select="./@epd:module"/> for LCIA indicator <xsl:value-of select="$name"/> (<xsl:value-of select="$uuid"/>).</xsl:with-param>
                </xsl:call-template>               
            </xsl:if>
        </xsl:for-each>
    </xsl:template>

</xsl:stylesheet>
