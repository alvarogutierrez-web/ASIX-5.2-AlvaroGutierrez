<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <payments>
            <xsl:for-each select="//ROW">
                <payment>
                    <checkNumber><xsl:value-of select="checkNumber"/></checkNumber>
                    <paymentDate><xsl:value-of select="paymentDate"/></paymentDate>
                    <amount><xsl:value-of select="amount"/></amount>
                    
                    <customer customerNumber="{customerNumber}">
                        <customerName><xsl:value-of select="customerName"/></customerName>
                        <contactLastName><xsl:value-of select="contactLastName"/></contactLastName>
                        <contactFirstName><xsl:value-of select="contactFirstName"/></contactFirstName>
                        <phone><xsl:value-of select="phone"/></phone>
                        <addressLine1><xsl:value-of select="addressLine1"/></addressLine1>
                        <addressLine2><xsl:value-of select="addressLine2"/></addressLine2>
                        <city><xsl:value-of select="city"/></city>
                        <state><xsl:value-of select="state"/></state>
                        <postalCode><xsl:value-of select="postalCode"/></postalCode>
                        <country><xsl:value-of select="country"/></country>
                        <salesRepEmployeeNumber><xsl:value-of select="salesRepEmployeeNumber"/></salesRepEmployeeNumber>
                        <creditLimit><xsl:value-of select="creditLimit"/></creditLimit>
                    </customer>
                </payment>
            </xsl:for-each>
        </payments>
    </xsl:template>
</xsl:stylesheet>