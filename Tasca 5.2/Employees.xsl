<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <Employees>
            <xsl:for-each select="//ROW">
                <Employee employeeNumber="{employeeNumber}">
                    <lastName><xsl:value-of select="lastName"/></lastName>
                    <firstName><xsl:value-of select="firstName"/></firstName>
                    <extension><xsl:value-of select="extension"/></extension>
                    <email><xsl:value-of select="email"/></email>
                    <reportsTo><xsl:value-of select="reportsTo"/></reportsTo>
                    <jobTitle><xsl:value-of select="jobTitle"/></jobTitle>
                    
                    <Office 
                        ofCode="{ofCode}" 
                        ofCity="{ofCity}" 
                        ofPhone="{ofPhone}" 
                        ofAdd1="{ofAdd1}" 
                        ofAdd2="{ofAdd2}" 
                        ofState="{ofState}" 
                        ofCountry="{ofCountry}" 
                        ofPostalCode="{ofPostalCode}" 
                        ofTerritory="{ofTerritory}" 
                    />
                </Employee>
            </xsl:for-each>
        </Employees>
    </xsl:template>
</xsl:stylesheet>