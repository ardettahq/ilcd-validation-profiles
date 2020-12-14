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

    <xsl:template match="*[local-name()='classificationInformation']" priority="1000"/>

</xsl:stylesheet>
