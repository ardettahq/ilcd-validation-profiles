<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common" xmlns:categories="http://lca.jrc.it/ILCD/Categories"
    xmlns:locations="http://lca.jrc.it/ILCD/Locations" xmlns:lciamethodologies="http://lca.jrc.it/ILCD/LCIAMethodologies" xmlns:process="http://lca.jrc.it/ILCD/Process"
    xmlns:lciamethod="http://lca.jrc.it/ILCD/LCIAMethod" xmlns:flow="http://lca.jrc.it/ILCD/Flow" xmlns:flowproperty="http://lca.jrc.it/ILCD/FlowProperty"
    xmlns:unitgroup="http://lca.jrc.it/ILCD/UnitGroup" xmlns:source="http://lca.jrc.it/ILCD/Source" xmlns:contact="http://lca.jrc.it/ILCD/Contact"
    xmlns:common="http://lca.jrc.it/ILCD/Common" xmlns:epd="http://www.iai.kit.edu/EPD/2013" xmlns:matml="http://www.matml.org/">

    <xsl:import href="validate-common-1.0.xsl"/>

    <xsl:template match="/">
        <xsl:apply-templates/>
    </xsl:template>

    <xsl:template match="process:processDataSet">
        <xsl:call-template name="checkFieldsPresence"/>
        <xsl:call-template name="checkMandatoryModules"/>
    </xsl:template>

    <xsl:template match="flow:flowDataSet">
        <xsl:call-template name="checkFlowMaterialProperties"/>
    </xsl:template>

    <xsl:template name="checkFlowMaterialProperties">
        <xsl:variable name="matMLContent" select="/flow:flowDataSet/flow:flowInformation/flow:dataSetInformation/common:other/matml:MatML_Doc"/>
        
        <xsl:variable name="numberOfDeclaredProperties" select="count($matMLContent/matml:Metadata/matml:PropertyDetails)"/>

		<xsl:variable name="refFP" select="/flow:flowDataSet/flow:flowProperties/flow:flowProperty[@dataSetInternalID=/flow:flowDataSet/flow:flowInformation/flow:quantitativeReference/flow:referenceToReferenceFlowProperty]/flow:referenceToFlowPropertyDataSet/@refObjectId" />
        
        <!-- any material properties declared? -->
        <xsl:choose>
            <xsl:when test="$numberOfDeclaredProperties=0">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">No material properties are declared.</xsl:with-param>
                </xsl:call-template>                              
            </xsl:when>
        </xsl:choose>

      <xsl:variable name="convfactor" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='conversion factor to 1 kg']]/@id]/matml:Data/text()"/>
       
		<!-- evaluate reference flow property: -->
		<xsl:choose>
			<!-- Volume -->
			<xsl:when test="$refFP='93a60a56-a3c8-22da-a746-0800200c9a66'">
				<!-- require gross density -->
             <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density'])=0">
                 <xsl:call-template name="validationEvent">
                     <xsl:with-param name="type" select="'warning'"/>
                     <xsl:with-param name="message">Reference flow property is 'Volume', but required material property 'gross density' is not declared.</xsl:with-param>
                 </xsl:call-template>                                                  
             </xsl:if>
			   
			   <!-- gross density must be equal to conv.factor to 1 kg -->       
			   <xsl:variable name="grossdensity" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='gross density']]/@id]/matml:Data/text()"/>        
			   
			   <xsl:if test="$grossdensity!='' and $convfactor!='' and $grossdensity!=$convfactor">
			      <xsl:call-template name="validationEvent">
			         <xsl:with-param name="message">Reference flow property is 'Volume', so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="$convfactor"/>) must match the value of the material property 'gross density' (<xsl:value-of select="$grossdensity"/>).</xsl:with-param>
			      </xsl:call-template>                                                  
			   </xsl:if>

			</xsl:when>
			
		   <!-- Area -->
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
			
			   <!-- grammage must be equal to conv.factor to 1 kg -->       
			   <xsl:variable name="grammage" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='grammage']]/@id]/matml:Data/text()"/>        
			   
			   <xsl:if test="$grammage!='' and $convfactor!='' and $grammage!=$convfactor">
			      <xsl:call-template name="validationEvent">
			         <xsl:with-param name="message">Reference flow property is 'Area', so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="$convfactor"/>) must match the value of the material property 'grammage' (<xsl:value-of select="$grammage"/>).</xsl:with-param>
			      </xsl:call-template>                                                  
			   </xsl:if>
			
			</xsl:when>

		   <!-- Length -->
			<xsl:when test="$refFP='838aaa23-0117-11db-92e3-0800200c9a66'">
				<!-- require linear density -->
             <xsl:if test="count($matMLContent/matml:Metadata/matml:PropertyDetails/matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='linear density'])=0">
                 <xsl:call-template name="validationEvent">
                     <xsl:with-param name="message">Reference flow property is 'Length', but required material property 'linear density' is not declared.</xsl:with-param>
                 </xsl:call-template>                                                  
             </xsl:if>
			   
			   <!-- linear density must be equal to conv.factor to 1 kg -->       
			   <xsl:variable name="lineardensity" select="$matMLContent/matml:Material/matml:BulkDetails/matml:PropertyData[@property=//matml:Metadata/matml:PropertyDetails[matml:Name[translate(text(),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz')='lineardensity']]/@id]/matml:Data/text()"/>        
			   
			   <xsl:if test="$lineardensity!='' and $convfactor!='' and $lineardensity!=$convfactor">
			      <xsl:call-template name="validationEvent">
			         <xsl:with-param name="message">Reference flow property is 'Length', so the value of the material property 'conversion factor to 1 kg' (<xsl:value-of select="$convfactor"/>) must match the value of the material property 'linear density' (<xsl:value-of select="$lineardensity"/>).</xsl:with-param>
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

		</xsl:choose>		

    </xsl:template>
    

    <xsl:template name="checkFieldsPresence">

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']"/>
            <xsl:with-param name="elementDesc" select="'OEKOBAU.DAT categories'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:quantitativeReference/process:referenceToReferenceFlow"/>
            <xsl:with-param name="elementDesc" select="'reference to reference flow in section quantitative reference'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:time/common:referenceYear"/>
            <xsl:with-param name="elementDesc" select="'reference year'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:time/common:dataSetValidUntil"/>
            <xsl:with-param name="elementDesc" select="'data set valid until'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:geography/process:locationOfOperationSupplyOrProduction/@location"/>
            <xsl:with-param name="elementDesc" select="'location'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologyDescriptionAndIncludedProcesses"/>
            <xsl:with-param name="elementDesc" select="'technology description'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:processInformation/process:technology/process:technologicalApplicability"/>
            <xsl:with-param name="elementDesc" select="'technical purpose'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkValue">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/process:typeOfDataSet"/>
            <xsl:with-param name="value1" select="'EPD'"/>
            <xsl:with-param name="elementDesc" select="'type of dataset'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/common:other/epd:subType"/>
            <xsl:with-param name="elementDesc" select="'subtype of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkValue">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:LCIMethodAndAllocation/common:other/epd:subType"/>
            <xsl:with-param name="value1" select="'generic dataset'"/>
            <xsl:with-param name="value2" select="'representative dataset'"/>
            <xsl:with-param name="value3" select="'average dataset'"/>
            <xsl:with-param name="value4" select="'specific dataset'"/>
            <xsl:with-param name="value5" select="'template dataset'"/>
            <xsl:with-param name="elementDesc" select="'type of dataset'"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:modellingAndValidation/process:complianceDeclarations/process:compliance/common:referenceToComplianceSystem[@refObjectId = 'b00f9ec0-7874-11e3-981f-0800200c9a66']"/>
            <xsl:with-param name="elementDesc" select="'compliance to 15804 compliance system'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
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

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:modellingAndValidation/process:validation/process:review/common:referenceToNameOfReviewerAndInstitution"/>
            <xsl:with-param name="elementDesc" select="'Reviewer name and institution'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:administrativeInformation/process:dataEntryBy/common:referenceToDataSetFormat[@refObjectId = 'a97a0155-0234-4b87-b4ce-a45da52f2a40']"/>
            <xsl:with-param name="elementDesc" select="'Declaration of ILCD format 1.1'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element"
                select="process:administrativeInformation/process:dataEntryBy/common:referenceToDataSetFormat[@refObjectId = 'cba73800-7874-11e3-981f-0800200c9a66']"/>
            <xsl:with-param name="elementDesc" select="'Declaration of EPD Data Format Extensions'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:dataSetVersion"/>
            <xsl:with-param name="elementDesc" select="'dataset version'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

 <!--       <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:dateOfLastRevision"/>
            <xsl:with-param name="elementDesc" select="'date of last revision'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>
-->
        <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="process:administrativeInformation/process:publicationAndOwnership/common:referenceToOwnershipOfDataSet"/>
            <xsl:with-param name="elementDesc" select="'owner of dataset'"/>
            <xsl:with-param name="messagePrefix"/>
        </xsl:call-template>

        <xsl:apply-templates/>

    </xsl:template>

    <xsl:variable name="LCIIndicatorsLiteral">
        <LCIIndicator name="PERE">20f32be5-0398-4288-9b6d-accddd195317</LCIIndicator>
        <LCIIndicator name="PERM">fb3ec0de-548d-4508-aea5-00b73bf6f702</LCIIndicator>
        <LCIIndicator name="PERT">53f97275-fa8a-4cdd-9024-65936002acd0</LCIIndicator>
        <LCIIndicator name="PENRE">ac857178-2b45-46ec-892a-a9a4332f0372</LCIIndicator>
        <LCIIndicator name="PENRM">1421caa0-679d-4bf4-b282-0eb850ccae27</LCIIndicator>
        <LCIIndicator name="PENRT">06159210-646b-4c8d-8583-da9b3b95a6c1</LCIIndicator>
        <LCIIndicator name="SM">c6a1f35f-2d09-4f54-8dfb-97e502e1ce92</LCIIndicator>
        <LCIIndicator name="RSF">64333088-a55f-4aa2-9a31-c10b07816787</LCIIndicator>
        <LCIIndicator name="NRSF">89def144-d39a-4287-b86f-efde453ddcb2</LCIIndicator>
        <LCIIndicator name="FW">3cf952c8-f3a4-461d-8c96-96456ca62246</LCIIndicator>
        <LCIIndicator name="HWD">430f9e0f-59b2-46a0-8e0d-55e0e84948fc</LCIIndicator>
        <LCIIndicator name="NHWD">b29ef66b-e286-4afa-949f-62f1a7b4d7fa</LCIIndicator>
        <LCIIndicator name="RWD">3449546e-52ad-4b39-b809-9fb77cea8ff6</LCIIndicator>
        <LCIIndicator name="CRU">a2b32f97-3fc7-4af2-b209-525bc6426f33</LCIIndicator>
        <LCIIndicator name="MFR">d7fe48a5-4103-49c8-9aae-b0b5dfdbd6ae</LCIIndicator>
        <LCIIndicator name="MER">59a9181c-3aaf-46ee-8b13-2b3723b6e447</LCIIndicator>
        <LCIIndicator name="EEE">4da0c987-2b76-40d6-9e9e-82a017aaaf29</LCIIndicator>
        <LCIIndicator name="EET">98daf38a-7a79-46d3-9a37-2b7bd0955810</LCIIndicator>
   </xsl:variable>

    <xsl:variable name="LCIAIndicatorsLiteral">
        <LCIAIndicator name="GWP">77e416eb-a363-4258-a04e-171d843a6460</LCIAIndicator>
        <LCIAIndicator name="ODP">06dcd26f-025f-401a-a7c1-5e457eb54637</LCIAIndicator>
        <LCIAIndicator name="AP">b4274add-93b7-4905-a5e4-2e878c4e4216</LCIAIndicator>
        <LCIAIndicator name="EP">f58827d0-b407-4ec6-be75-8b69efb98a0f</LCIAIndicator>
        <LCIAIndicator name="POCP">1e84a202-dae6-42aa-9e9d-71ea48b8be00</LCIAIndicator>
        <LCIAIndicator name="ADPE">f7c73bb9-ab1a-4249-9c6d-379a0de6f67e</LCIAIndicator>
        <LCIAIndicator name="ADPF">804ebcdf-309d-4098-8ed8-fdaf2f389981</LCIAIndicator>
    </xsl:variable>

    <xsl:variable name="LCIAIndicators"
                  select="document('')//xsl:variable[@name='LCIAIndicatorsLiteral']/*" />

    <xsl:template name="checkMandatoryModules">
        <xsl:variable name="originalDocument" select="/" />

        <xsl:for-each select="$LCIAIndicators">
            <xsl:variable name="currentIndicatorUUID" select="./text()"/>
            <xsl:variable name="countA1toA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1-A3' and string-length(text())!=0])"/>
            <xsl:variable name="countA1" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A1' and string-length(text())!=0])"/>
            <xsl:variable name="countA2" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A2' and string-length(text())!=0])"/>
            <xsl:variable name="countA3" select="count($originalDocument/process:processDataSet/process:LCIAResults/process:LCIAResult[process:referenceToLCIAMethodDataSet/@refObjectId=$currentIndicatorUUID]/common:other/epd:amount[@epd:module='A3' and string-length(text())!=0])"/>

            <!-- make an exception for generic datasets in specific OEKOBAUDAT categories that only model usage, EoL, energy&transport services -->
            <xsl:variable name="makeException">
                <xsl:choose>
                    <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']">
                        <xsl:choose>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='9']">
                                <xsl:value-of select="true()"/>
                            </xsl:when>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='0' and @classId='100']">
                                <xsl:value-of select="true()"/>
                            </xsl:when>
                            <xsl:when test="$originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='1' and @classId='8.6']">
                                <xsl:value-of select="true()"/>
                            </xsl:when>
                            <xsl:when test="starts-with($originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:name/process:baseName[@xml:lang='de'], 'Strom') and $originalDocument/process:processDataSet/process:processInformation/process:dataSetInformation/process:classificationInformation/common:classification[translate(@name, 'abcdefghijklmnopqrstuvwxyz', 'ABCDEFGHIJKLMNOPQRSTUVWXYZ') = 'OEKOBAU.DAT']/common:class[@level='2' and @classId='9.2.05']">
                                <xsl:value-of select="true()"/>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:value-of select="false()"/>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="false()"/>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>

            <xsl:if test="$makeException='false' and ($countA1toA3=0 and ($countA1 + $countA2 + $countA3 != 3))">
                <xsl:call-template name="validationEvent">
                    <xsl:with-param name="message">module A1-A3 has not been declared for indicator <xsl:value-of select="./@name"/></xsl:with-param>
                </xsl:call-template>
            </xsl:if>
        </xsl:for-each>

    </xsl:template>

    <xsl:template match="*[local-name()='classificationInformation']" priority="1000"/>

</xsl:stylesheet>
