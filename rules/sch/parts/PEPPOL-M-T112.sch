<?xml version="1.0" encoding="UTF-8"?>
<pattern xmlns="http://purl.oclc.org/dsdl/schematron">

	<rule context="cbc:CustomizationID">
		<assert id="PEPPOL-T112-R001"
				test="starts-with(normalize-space(.), 'urn:fdc:peppol.eu:poacc:trns:order_agreement_response:3')"
				flag="fatal">[PEPPOL-T112-R001]-Specification identifier SHALL start with the value 'urn:fdc:peppol.eu:poacc:trns:order_agreement_response:3'.</assert>
	</rule>

	<rule context="cac:DocumentResponse/cac:Response/cbc:ResponseCode[normalize-space(.) = 'RE']">
		<assert id="PEPPOL-T112-R011"
				test="/ubl:ApplicationResponse/cbc:Note[normalize-space(.) != '']"
				flag="fatal">[PEPPOL-T112-R011]-An order agreement response that rejects the order agreement SHALL state the reason for the rejection in a note.</assert>
	</rule>

</pattern>
