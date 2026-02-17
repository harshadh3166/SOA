xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns1="http://www.dataaccess.com/webservicesserver/";
(:: import schema at "../WSDL/BSWSDLDocument.wsdl" ::)
declare namespace ns2="http://www.example.org";
(:: import schema at "../Schemas/NumberToWord.xsd" ::)

declare variable $Responsee as element() (:: schema-element(ns1:NumberToWordsResponse) ::) external;

declare function local:func($Responsee as element() (:: schema-element(ns1:NumberToWordsResponse) ::)) as element() (:: schema-element(ns2:NumberToWordsResponse) ::) {
    <ns2:NumberToWordsResponse>
        <ns2:outputNumberToWordsResult>{fn:data($Responsee/ns1:NumberToWordsResult)}</ns2:outputNumberToWordsResult>
    </ns2:NumberToWordsResponse>
};

local:func($Responsee)
