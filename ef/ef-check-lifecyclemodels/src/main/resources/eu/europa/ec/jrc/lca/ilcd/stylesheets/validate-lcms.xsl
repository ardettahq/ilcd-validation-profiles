<?xml version="1.0" encoding="UTF-8"?>
<!-- ILCD Format Version 1.1_SNAPSHOT Tools Build 1016 -->
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:exslt="http://exslt.org/common"
   xmlns:process="http://lca.jrc.it/ILCD/Process" xmlns:lcm="http://eplca.jrc.ec.europa.eu/ILCD/LifeCycleModel/2017"
   xmlns:common="http://lca.jrc.it/ILCD/Common">

   <xsl:include href="validate-common-1.0.xsl"/>

   <xsl:output indent="no" method="text"/>

   <xsl:variable name="version" select="'1.1'"/>


   <!-- process dataset-specific validation -->
   <!--
       For Life Cycle Model datasets, this will check the following:

       1. whether multiplication factor is present
       2. parameter syntax:
            o	Parameter names may be up to 15 characters long.
            o	Parameter names shall only contain alphabetic characters, digits, underscores and dashes (no spaces or other special characters are allowed).
            o	Parameter names shall begin with an alphabetic character, not a digit or special character (e.g. names like “2parameters” are not allowed).
            o	A formula must not be longer than 255 characters.
       3. TODO the reference process bears all necessary metadata
       5. the LCIA results for all EF methods are declared in the reference process
   -->

   <xsl:template match="lcm:lifeCycleModelDataSet">
      <xsl:call-template name="checkMultiplicationFactorPresence"/>
      <xsl:call-template name="checkParameterSyntax"/>
      <xsl:call-template name="checkMetaDataInReferenceProcess"/>
      <xsl:call-template name="checkLCIAResultsPresence"/>

   </xsl:template>


   <!-- checks whether multiplication factor is present -->
   <xsl:template name="checkMultiplicationFactorPresence">
      <xsl:for-each select="lcm:lifeCycleModelInformation/lcm:technology/lcm:processes/lcm:processInstance">
         <xsl:call-template name="checkPresence">
            <xsl:with-param name="element" select="@multiplicationFactor"/>
            <xsl:with-param name="elementDesc" select="'multiplicationFactor attribute'"/>
            <xsl:with-param name="messagePrefix" select="'fpp'"/>
            <xsl:with-param name="suppressDefaultPrefix" select="'true'"/>
         </xsl:call-template>
      </xsl:for-each>
   </xsl:template>



   <!-- enforce syntax rules for parameters -->
   <!--
      o	Parameter names may be up to 15 characters long. 
      o	Parameter names shall only contain alphabetic characters, digits, underscores and dashes (no spaces or other special characters are allowed). 
      o	Parameter names shall begin with an alphabetic character, not a digit or special character (e.g. names like “2parameters” are not allowed). 
   -->
   <xsl:template name="checkParameterSyntax">
      <xsl:for-each select="lcm:lifeCycleModelInformation/lcm:technology/lcm:processes/lcm:processInstance/lcm:parameters/lcm:parameter">
         <xsl:variable name="instanceId" select="ancestor::lcm:processInstance/@dataSetInternalID"/>
         <xsl:variable name="paramName" select="@name"/>
         <xsl:variable name="paramValue" select="text()"/>

         <!-- prepare first part of the message for any possible events -->
         <xsl:variable name="prefix" select="concat('parameter name ', $paramName, ' on process instance ', $instanceId)"/>

         <!-- parameter names may be up to 15 characters long -->
         <xsl:if test="string-length($paramName) &gt; 15">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="concat($prefix, ' exceeds maximum length for parameter names of 15 characters')"/>
            </xsl:call-template>
         </xsl:if>

         <!-- parameter names must start with an alphabetic character -->
         <xsl:if test="string-length(translate(substring($paramName, 1, 1), 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPYRSTUVWXYZ', '')) != 0">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="concat($prefix, ' must start with an alphabetic character')"/>
            </xsl:call-template>
         </xsl:if>

         <!-- parameter names shall only contain alphabetic characters, digits, underscores and dashes (no spaces or other special characters are allowed) -->
         <xsl:if
            test="string-length(translate(substring($paramName, 1, string-length($paramName)), 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPYRSTUVWXYZ0123456789_-', '')) != 0">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="concat($prefix, ' must only contain alphanumeric characters, underscores and dashes')"/>
            </xsl:call-template>
         </xsl:if>

         <!-- a formula must not be longer than 255 characters -->
         <xsl:if test="string-length($paramValue) &gt; 255">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="concat($prefix, ' has a formula longer than 255 characters, but 255 is the maximum allowed length')"/>
            </xsl:call-template>
         </xsl:if>

      </xsl:for-each>

   </xsl:template>


   <!-- 3. TODO the reference process bears all necessary metadata -->
   <xsl:template name="checkMetaDataInReferenceProcess">

   </xsl:template>


   <!-- check that LCIA results are present in reference process -->
   <xsl:template name="checkLCIAResultsPresence">
      <xsl:variable name="referenceProcessInternalId" select="lcm:lifeCycleModelInformation/lcm:quantitativeReference/lcm:referenceToReferenceProcess"/>

      <xsl:variable name="referenceProcessUUID"
         select="lcm:lifeCycleModelInformation/lcm:technology/lcm:processes/lcm:processInstance[@dataSetInternalID = $referenceProcessInternalId]/lcm:referenceToProcess/@refObjectId"/>
      <xsl:variable name="referenceProcessURI"
         select="lcm:lifeCycleModelInformation/lcm:technology/lcm:processes/lcm:processInstance[@dataSetInternalID = $referenceProcessInternalId]/lcm:referenceToProcess/@uri"/>

      <xsl:choose>
         <!-- no reference to reference process -->
         <xsl:when test="string-length($referenceProcessInternalId) = 0">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="'No reference to the reference process is declared.'"/>
            </xsl:call-template>
         </xsl:when>

         <!-- no UUID and URI on referenceToProcess -->
         <xsl:when test="string-length($referenceProcessUUID) + string-length($referenceProcessURI) = 0">
            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message" select="'The reference to the reference process could not be resolved, neither a UUID nor a URI are specified.'"/>
            </xsl:call-template>
         </xsl:when>

         <!-- TODO: handle case where process cannot be found -->
         <xsl:otherwise>
            <xsl:variable name="processByUUID" select="document(concat('../processes/', $referenceProcessUUID, '.xml'))"/>
                        <xsl:variable name="processByURI" select="document($referenceProcessURI)"/>

            <!-- debug message -->
<!--            <xsl:call-template name="validationEvent">
               <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
               <xsl:with-param name="message"><xsl:value-of select="count($processByURI/*/*)"/> - <xsl:value-of
                  select="count($processByUUID/*/*)"/> </xsl:with-param>
            </xsl:call-template>-->

           <xsl:variable name="indicatorsCount" select="count($processByURI//process:LCIAResults)"/>

            <xsl:if test="$indicatorsCount=0">
               <xsl:call-template name="validationEvent">
                  <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
                  <xsl:with-param name="message">no LCIA results found in reference process <xsl:value-of select="$referenceProcessUUID"/> (but they must be declared here)</xsl:with-param>
               </xsl:call-template>
            </xsl:if>

         </xsl:otherwise>
      </xsl:choose>



   </xsl:template>



   <!-- check version attribute -->
   <xsl:template match="/*/@version">
      <xsl:if test="string(.) != $version">
         <xsl:call-template name="validationEvent">
            <xsl:with-param name="fancyMessages" select="$fancyMessages"/>
            <xsl:with-param name="message">Invalid schema version found in input document: <xsl:value-of select="."/> found, <xsl:value-of select="$version"/>
               expected.</xsl:with-param>
         </xsl:call-template>
      </xsl:if>
   </xsl:template>


</xsl:stylesheet>
