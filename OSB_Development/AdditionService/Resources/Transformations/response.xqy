xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns1="http://www.harshadh.org/addition";
(:: import schema at "../Schemas/addition.xsd" ::)

declare variable $request as element() (:: schema-element(ns1:additionRequest) ::) external;

declare function local:func($request as element() (:: schema-element(ns1:additionRequest) ::)) as element() (:: schema-element(ns1:additionResponse) ::) {
    <ns1:additionResponse>
        <ns1:statusCode>200</ns1:statusCode>
        <ns1:statusMessage>Transaction Processes Successfully</ns1:statusMessage>
        <ns1:outputResult>{fn:data($request/ns1:inputNumber1)+fn:data($request/ns1:inputNumber2)}</ns1:outputResult>
    </ns1:additionResponse>
};

local:func($request)
