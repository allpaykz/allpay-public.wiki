API на доступ к системе агентам и мерчантам предоставляется через SOAP. 
Для безопасного обмена сообщениями все XML подписываются обеими сторонами. Подпись реализована по стандарту W3C описанными в XSD схеме [XmlDSig](https://www.w3.org/TR/xmldsig-core/).
Все запросы и ответы подписываются и валидируются.

### Использования API на джава

Пример АПИ, который можно использовать, можно найти здесь: [создания клиента](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/allpay-public-soap/allpay-public-soap-demo/src/main/java/kz/allpay/soap/demo/CashInServlet.java#L77) и [вызов](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/allpay-public-soap/allpay-public-soap-demo/src/main/java/kz/allpay/soap/demo/CashInServlet.java#L96)
Сама логика добавления метаинформации и подписи находится [здесь](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/allpay-public-soap/allpay-public-soap-common/src/main/java/kz/allpay/mfs/ws/soap/handlers/SecuritySoapHandlerClient.java) и [здесь](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/webshop-integration/webshop-integration-keypair/src/main/java/kz/allpay/mfs/webshop/signature/SignatureUtils.java#L70)

### Реализация подписи на других языках

Допустим у нас есть запрос
```xml
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"><soap:Header><certificateNumber xmlns="https://allpay.kz">27</certificateNumber></soap:Header><soap:Body><ns2:createCashInTransaction xmlns:ns2="http://www.allpay.kz/mfs/soap/TransactionManagement/1.1"><CashInRequest><header><lang>ru</lang><timestamp>2018-08-10T19:04:11.385+06:00</timestamp><requester>10124213</requester></header><toUserName>77072734954</toUserName><amount>10</amount><GUID>fa495ffa-4825-485e-9b14-a04c6d8315d2</GUID></CashInRequest></ns2:createCashInTransaction></soap:Body></soap:Envelope>
```

После подписи он должен выглядеть следущим образом(DigestValue должен совпадать каким бы ключем вы не подписывали, потому что ключ на это не влияет. Однако значение SignatureValue будет другим, потому что вы будете использовать свой ключ. Но можно по крайней мере сверять DigestValue при реализации алгоритма.):
```xml
<?xml version="1.0" encoding="UTF-8"?><soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/"><soap:Header><certificateNumber xmlns="https://allpay.kz">27</certificateNumber><Signature xmlns="http://www.w3.org/2000/09/xmldsig#"><SignedInfo><CanonicalizationMethod Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#WithComments"/><SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/><Reference URI=""><Transforms><Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/></Transforms><DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/><DigestValue>MFkKCT+PVBN914FvQfybUr47YjA=</DigestValue></Reference></SignedInfo><SignatureValue>UkSrOS+/MtHtPylIkqufcn5eVAHuLasmVF+HtBj/x+hUDHzPaNDQ08KufNCmbNenb/2CVnWbbOH0
QY4BT2IWCnLIwyVm34hBmHIASkBPaT3P27k/USW0KCKTXzPAAbZn8ScgxT8QUaem8KNlp/J/kbU7
ZlF+MGq0SbhcNZl6fpY=</SignatureValue></Signature></soap:Header><soap:Body><ns2:createCashInTransaction xmlns:ns2="http://www.allpay.kz/mfs/soap/TransactionManagement/1.1"><CashInRequest><header><lang>ru</lang><timestamp>2018-08-10T19:04:11.385+06:00</timestamp><requester>10124213</requester></header><toUserName>77072734954</toUserName><amount>10</amount><GUID>fa495ffa-4825-485e-9b14-a04c6d8315d2</GUID></CashInRequest></ns2:createCashInTransaction></soap:Body></soap:Envelope>
```

Отформатируем для удобства чтения обе xml(но после подписи и до отправки на сервер allpay лучше не форматировать, так как это может сломать подпись. Форматирование добавлено сюда для наглядности):

До подписи:
```xml
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    <soap:Body>
        <ns2:createCashInTransaction xmlns:ns2="http://www.allpay.kz/mfs/soap/TransactionManagement/1.1">
            <CashInRequest>
                <header>
                    <lang>ru</lang>
                    <timestamp>2018-08-10T19:04:11.385+06:00</timestamp>
                    <requester>10124213</requester>
                </header>
                <toUserName>77072734954</toUserName>
                <amount>10</amount>
                <GUID>fa495ffa-4825-485e-9b14-a04c6d8315d2</GUID>
            </CashInRequest>
        </ns2:createCashInTransaction>
    </soap:Body>
</soap:Envelope>
```

После подписи

```xml
<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
    <soap:Header>
        <certificateNumber xmlns="https://allpay.kz">27</certificateNumber>
        <Signature xmlns="http://www.w3.org/2000/09/xmldsig#">
            <SignedInfo>
                <CanonicalizationMethod Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#WithComments"/>
                <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
                <Reference URI="">
                    <Transforms>
                        <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
                    </Transforms>
                    <DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/>
                    <DigestValue>MFkKCT+PVBN914FvQfybUr47YjA=</DigestValue>
                </Reference>
            </SignedInfo>
            <SignatureValue>UkSrOS+/MtHtPylIkqufcn5eVAHuLasmVF+HtBj/x+hUDHzPaNDQ08KufNCmbNenb/2CVnWbbOH0
            aQY4BT2IWCnLIwyVm34hBmHIASkBPaT3P27k/USW0KCKTXzPAAbZn8ScgxT8QUaem8KNlp/J/kbU7
            ZlF+MGq0SbhcNZl6fpY=</SignatureValue>
        </Signature>
    </soap:Header>
    <soap:Body>
        <ns2:createCashInTransaction xmlns:ns2="http://www.allpay.kz/mfs/soap/TransactionManagement/1.1">
            <CashInRequest>
                <header>
                    <lang>ru</lang>
                    <timestamp>2018-08-10T19:04:11.385+06:00</timestamp>
                    <requester>10124213</requester>
                </header>
                <toUserName>77072734954</toUserName>
                <amount>10</amount>
                <GUID>fa495ffa-4825-485e-9b14-a04c6d8315d2</GUID>
            </CashInRequest>
        </ns2:createCashInTransaction>
    </soap:Body>
</soap:Envelope>
```

Таким образом шаги, которые необходимо произвести для подписи:
1. Добавить "/Envelope/Header/certificateNumber" тэг, где его контент представляет номер сертификата(Содержится в названии архива который можно скачать с сайта allpay).
2. Провести [каноникализацию](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/webshop-integration/webshop-integration-keypair/src/main/java/kz/allpay/mfs/webshop/signature/SignatureUtils.java#L276) полученного сообщения используя  метод "XML-SEC Rec for exclusive canonicalization with comments"
3. Подписать полученное сообщение по следующему [примеру](https://github.com/allpaykz/allpay-public/blob/246a0a7975821a1ab5a51056239b6310aea6746b/webshop-integration/webshop-integration-keypair/src/main/java/kz/allpay/mfs/webshop/signature/SignatureUtils.java#L70). А именно подписать весь документ используюя RSA_SHA1, канноникализацию в метаданных использовать - exclusive with comments. Сам ключ брать из архива, номер которого указан в certificateNumber
4. Поместить подпись в "/Envelope/Header" чтобы получилось как в вышеприведенном примере.

В том числе можно проверять подпись на корректность а также сгенерировать код [здесь](https://tools.chilkat.io/xmlDsigVerify.cshtml)

### Еще пример

Допустим имеем ключи:
```
-----BEGIN RSA PRIVATE KEY-----
MIICXAIBAAKBgQDMuzR3ZgSlAPcJ3H3da8x/hJe7Ec8x27yAPWgIEzCy7SZJ6MJC
f8TNSm4yru7Dm/5hucsgXxapkhRZ3I5prXraENl0nN810GM/BEOgWo6A3joO9g1K
sud69zTxAIa9y+USVluOZz58iPDvWGxJ6b1n7zUyiskRrfOP+wa3bh6VLwIDAQAB
AoGAKvqJ0x7pjrIbKkjNa3Q74/Ez4SOl+XOFqO47LqbIrGc4iH+CeG9WIzqi06UB
nrLavi1AxTTxDvwJpau1gd3XUhviDO5e9sQAr3xbFNjtl0pBfdJAkLkZd6FNyBzf
rAhuwp9PZq7nm6nx4sSdWtwuQCCXfg8/P5oOJkNY+/BqnoECQQDoLhnh5DTYqeqy
XFSJ37FCpQDGaDs0ttoEU5oRmpbhucHZPk1BZSw/0QplitkS0xMeVlUeIOBRRm24
TZTzNtfPAkEA4bwykWBbAmCn/xcYPEMulSEq2KEsCvg8HqfajK38j/uyeUfdjjsQ
6tS1FNFyvwC6lRxeZZldlgdfoxYJL2xkoQJBAL3YLDujUH60eP48NrfBm3xF1Ntm
kLqqpJuTDFBGmgaZz+JlaeAF7OeFcr3SiWo2AtT0fIa1FRX/w2lGrnssJcsCQHhB
7KaqMJHpsFYjlZO1LsHf85WI94+4gz7JqZK8tgp2yrP150B4kyCnxPicRIcg+kWp
4Vg7BjKBJyAZAzeyhUECQFG69Y+V1x/yl+Y4AchTo4BNPmIhFM5xK1kHHprw7W+0
rsWDXZDgeTUUmndXsGQr3O9BcrhL3K1PQfnIwsNi/EU=
-----END RSA PRIVATE KEY-----

-----BEGIN PUBLIC KEY-----
MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDMuzR3ZgSlAPcJ3H3da8x/hJe7
Ec8x27yAPWgIEzCy7SZJ6MJCf8TNSm4yru7Dm/5hucsgXxapkhRZ3I5prXraENl0
nN810GM/BEOgWo6A3joO9g1Ksud69zTxAIa9y+USVluOZz58iPDvWGxJ6b1n7zUy
iskRrfOP+wa3bh6VLwIDAQAB
-----END PUBLIC KEY-----
```

И неподписанный запрос:
```
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<SOAP-ENV:Envelope xmlns:SOAP-ENV="http://schemas.xmlsoap.org/soap/envelope/">
<SOAP-ENV:Header>
</SOAP-ENV:Header>
<SOAP-ENV:Body xmlns:SOAP-SEC="http://schemas.xmlsoap.org/soap/security/2000-12" SOAP-SEC:id="Body">
<tran:getTransaction xmlns:tran="http://www.allpay.kz/mfs/soap/TransactionManagement">
<GetTransactionRequest>
<transactionNumber>1</transactionNumber>
</GetTransactionRequest>
</tran:getTransaction>
</SOAP-ENV:Body>
</SOAP-ENV:Envelope>
```

Подписав приватным ключем, получаем:
```
<?xml version="1.0" encoding="UTF-8" standalone="no"?><SOAP-ENV:Envelope xmlns:SOAP-ENV="http://schemas.xmlsoap.org/soap/envelope/">
<SOAP-ENV:Header>
<Signature xmlns="http://www.w3.org/2000/09/xmldsig#"><SignedInfo><CanonicalizationMethod Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#WithComments"/><SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/><Reference URI=""><Transforms><Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/></Transforms><DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/><DigestValue>78Jh+h7250SEZaFDwPH9IaR0yx4=</DigestValue></Reference></SignedInfo><SignatureValue>v/G+PFikMm0iLjZ9jcZoDQYolGyhLPuD7Rd9hRglH1K7sCds3tW3Qc93oW7l9AyP9ReXfO3gIz1V
O6xu1gr0VcJDrtSRiG8KFE80lnbliJ7rxUHx68kvbpOsKEFOuiCzTuquRfEa4PknMZQpHDp2qFAx
UvtCeAWWrN5hh0YzGLs=</SignatureValue></Signature></SOAP-ENV:Header>
<SOAP-ENV:Body xmlns:SOAP-SEC="http://schemas.xmlsoap.org/soap/security/2000-12" SOAP-SEC:id="Body">
<tran:getTransaction xmlns:tran="http://www.allpay.kz/mfs/soap/TransactionManagement">
<GetTransactionRequest>
<transactionNumber>1</transactionNumber>
</GetTransactionRequest>
</tran:getTransaction>
</SOAP-ENV:Body>
</SOAP-ENV:Envelope>
```

Его же можно валидировать публичным ключем