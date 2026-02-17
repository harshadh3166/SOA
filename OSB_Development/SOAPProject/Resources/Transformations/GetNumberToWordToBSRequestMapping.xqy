xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns2="http://www.dataaccess.com/webservicesserver/";
(:: import schema at "../WSDL/BSWSDLDocument.wsdl" ::)
declare namespace ns1="http://www.example.org";
(:: import schema at "../Schemas/NumberToWord.xsd" ::)

declare variable $Request as element() (:: schema-element(ns1:NumberToWords) ::) external;

declare function local:func($Request as element() (:: schema-element(ns1:NumberToWords) ::)) as element() (:: schema-element(ns2:NumberToWords) ::) {
    <ns2:NumberToWords>
        <ns2:ubiNum>{fn:data($Request/ns1:inputNumber)}</ns2:ubiNum>
    </ns2:NumberToWords>
};

local:func($Request)
