<?xml version="1.0" encoding="UTF-8"?>
<pattern xmlns="http://purl.oclc.org/dsdl/schematron">

    <rule context="cbc:ProfileID">
        <assert id="PEPPOL-T21-R017"
                test="some $p in tokenize('urn:fdc:peppol.eu:poacc:bis:catalogue_price_update_w_response:3', '\s') satisfies $p = normalize-space(.)"
                flag="fatal">[PEPPOL-T21-R017]-A catalogue price update transaction SHALL use profile catalogue price update with response.</assert>
    </rule>

    <rule context="cbc:CustomizationID">
        <assert id="PEPPOL-T21-R018"
                test="starts-with(normalize-space(.), 'urn:fdc:peppol.eu:poacc:trns:catalogue_price_update:3')"
                flag="fatal">[PEPPOL-T21-R018]-Specification identifier SHALL start with the value 'urn:fdc:peppol.eu:poacc:trns:catalogue_price_update:3'.</assert>
    </rule>

    <rule context="/ubl:CataloguePricingUpdate/cac:ValidityPeriod">
        <assert id="PEPPOL-T21-R001"
                test="not(cbc:StartDate) or not(cbc:EndDate) or number(translate(cbc:EndDate, '-', '')) &gt;= number(translate(cbc:StartDate, '-', ''))"
                flag="fatal">[PEPPOL-T21-R001]-A validity period end date SHALL be later or equal to a validity period start date</assert>
    </rule>

    <rule context="cac:ProviderParty">
        <assert id="PEPPOL-T21-R005"
                test="(cac:PartyName/cbc:Name) or (cac:PartyIdentification/cbc:ID)"
                flag="fatal">[PEPPOL-T21-R005]-A catalogue price update provider SHALL contain the full name or an identifier</assert>
    </rule>

    <rule context="cac:ReceiverParty">
        <assert id="PEPPOL-T21-R006"
                test="(cac:PartyName/cbc:Name) or (cac:PartyIdentification/cbc:ID)"
                flag="fatal">[PEPPOL-T21-R006]-A catalogue price update receiver SHALL contain the full name or an identifier</assert>
    </rule>

    <rule context="cac:SellerSupplierParty">
        <assert id="PEPPOL-T21-R009"
                test="(cac:Party/cac:PartyName/cbc:Name) or (cac:Party/cac:PartyIdentification/cbc:ID)"
                flag="fatal">[PEPPOL-T21-R009]-A catalogue price update supplier SHALL contain the full name or an identifier</assert>
    </rule>

    <rule context="cac:ContractorCustomerParty">
        <assert id="PEPPOL-T21-R010"
                test="(cac:Party/cac:PartyName/cbc:Name) or (cac:Party/cac:PartyIdentification/cbc:ID)"
                flag="fatal">[PEPPOL-T21-R010]-A catalogue price update customer SHALL contain the full name or an identifier</assert>
    </rule>

    <rule context="/ubl:CataloguePricingUpdate">
        <assert id="PEPPOL-T21-R012"
                test="count(cac:CataloguePricingUpdateLine) = count(distinct-values(cac:CataloguePricingUpdateLine/normalize-space(cbc:ID)))"
                flag="fatal">[PEPPOL-T21-R012]-Each catalogue price update line SHALL have a line identifier that is unique within the catalogue price update</assert>
    </rule>

    <rule context="cac:CataloguePricingUpdateLine/cac:RequiredItemLocationQuantity">
        <assert id="PEPPOL-T21-R008"
                test="not(cbc:MinimumQuantity) or number(cbc:MinimumQuantity) &gt;= 0"
                flag="fatal">[PEPPOL-T21-R008]-Quantity threshold SHALL NOT be negative</assert>
        <assert id="PEPPOL-T21-R011"
                test="not(cac:Price/cbc:PriceAmount) or number(cac:Price/cbc:PriceAmount) &gt;= 0"
                flag="fatal">[PEPPOL-T21-R011]-Prices of items SHALL NOT be negative</assert>
    </rule>

</pattern>
