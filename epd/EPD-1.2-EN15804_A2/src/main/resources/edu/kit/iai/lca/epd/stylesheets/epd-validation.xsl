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

       <xsl:call-template name="checkModules"/>
       
       <xsl:call-template name="checkPresence">
          <xsl:with-param name="element"
            select="process:processDataSet/process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = 'c0016b33-8cf7-415c-ac6e-deba0d21440d']"/>
          <xsl:with-param name="elementDesc" select="'compliance to 15804+A2 compliance system'"/>
          <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
          <xsl:with-param name="messagePrefix"/>
       </xsl:call-template>

    </xsl:template>
   
   
   <xsl:template name="checkModules">
      <!-- check for presence of C and D -->
      <xsl:for-each select="//common:other/epd:amount">
         <xsl:variable name="module" select="concat('|', @epd:module, '|')"/>
         <!-- check module name -->
         <xsl:choose>
            <xsl:when test="$module='||'">
               <xsl:call-template name="validationEvent">
                  <xsl:with-param name="message">No module declared for value <xsl:value-of select="./text()"/></xsl:with-param>
               </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
               <xsl:if test="not(contains($allowedModules, $module))">
                  <xsl:call-template name="validationEvent">
                     <xsl:with-param name="message">Module name '<xsl:value-of select="@epd:module"/>' is invalid. Only one of <xsl:value-of select="$allowedModules"/> is allowed.</xsl:with-param>                            
                  </xsl:call-template>
               </xsl:if>
            </xsl:otherwise>
         </xsl:choose>            
      </xsl:for-each>
      
      <!-- if D is declared, also C must be declared -->
      <xsl:if test="count(//common:other//epd:amount[@epd:module='D' and count(preceding-sibling::epd:amount[starts-with(@epd:module,'C')])=0 and count(following-sibling::epd:amount[starts-with(@epd:module,'C')])=0])!=0">
         <xsl:call-template name="validationEvent">
            <xsl:with-param name="message">A value for module D has been declared for at least one indicator without declaring a value for module C, which is required in this case.</xsl:with-param>                            
         </xsl:call-template>
      </xsl:if>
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
         <xsl:with-param name="uuid" select="'b5c611c6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'AP'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'6a37f984-a4b3-458a-a20a-64418c145fa2'"/>
         <xsl:with-param name="name" select="'GWP-total'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'2356e1ab-0185-4db5-86e5-16de51c7485c'"/>
         <xsl:with-param name="name" select="'GWP-b'"/>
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
         <xsl:with-param name="uuid" select="'ee1082d1-b0f7-43ca-a1f0-21e2a4a74511'"/>
         <xsl:with-param name="name" select="'ETP-fw'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c619fa-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'EP-m'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c614d2-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'EP-T'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c629d6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'ODP'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c610fe-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'POCP'"/>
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
<!--      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c602c6-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'PM'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b5c632be-def3-11e6-bf01-fe55135034f3'"/>
         <xsl:with-param name="name" select="'IR'"/>
      </xsl:call-template>
      <xsl:call-template name="checkLCIAIndicator">
         <xsl:with-param name="uuid" select="'b53ec18f-7377-4ad3-86eb-cc3f4f276b2b'"/>
         <xsl:with-param name="name" select="'EP-fw'"/>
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
