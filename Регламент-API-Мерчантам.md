# Описание интеграции с Мерчантами

Мерчант - Юридическое лицо или индивидуальный предприниматель, принимающий электронные деньги innopay в качестве оплаты товаров и услуг. И в данной интеграции читатель выступает в роли мерчанта.

Данный материал предназначен для демонстрации сценариев интеграции Innopay, содержит описание сценариев взаимодействия, описание протоколов и примеры реализации на языках Java, PHP.

### СОДЕРЖАНИЕ

1. [ПРИНЦИПЫ ВЗАИМОДЕЙСТВИЯ МЕЖДУ МАГАЗИНОМ И ПС INNOPAY](#ПРИНЦИПЫ-ВЗАИМОДЕЙСТВИЯ-МЕЖДУ-МАГАЗИНОМ-И-INNOPAY)
1. [ПОЛУЧЕНИЕ ЭЦП ДЛЯ ПОДПИСИ ЗАПРОСОВ](#ПОЛУЧЕНИЕ-ЭЦП-ДЛЯ-ПОДПИСИ-ЗАПРОСОВ)
1. [СЦЕНАРИЙ ПЛАТЕЖА](#СЦЕНАРИЙ-ПЛАТЕЖА)
1. [ТЕХНИЧЕСКИЕ ДЕТАЛИ ВЗАИМОДЕЙСТВИЯ](#ТЕХНИЧЕСКИЕ-ДЕТАЛИ-ВЗАИМОДЕЙСТВИЯ)
1. [ОПИСАНИЕ ФОРМАТА СООБЩЕНИЙ](#ОПИСАНИЕ-ФОРМАТА-СООБЩЕНИЙ)
    1. [WesbshopRequest](#webshoprequest)
    2. [WebshopResponse](#webshopresponse)
    3. [WebshopCustomerResponse](#webshopcustomerresponse)
2. [ИСПОЛЬЗОВАНИЕ ТЕСТОВОЙ СИСТЕМЫ INNOPAY](#ИСПОЛЬЗОВАНИЕ-ТЕСТВОЙ-СИСТЕМЫ-INNOPAY)
2. [ПРИМЕРЫ ДЕМО РЕАЛИЗАЦИЙ](#ПРИМЕРЫ-РЕАЛИЗАЦИЙ)


### ПРИНЦИПЫ ВЗАИМОДЕЙСТВИЯ МЕЖДУ МАГАЗИНОМ И INNOPAY

<img src="http://www.plantuml.com/plantuml/svg/fLRHJXD157sVhvZK5qreel7D1qBY1sZ4nEUYYv105zfjZ6zG534bDEe3YL6H-0D3tSgsMxQ_SEUFF7SwnTaoThiQJShUxhdtddFFpErACwerejRsbgWzZyA6fC-KKa9zkj9j8TodwZ9zq7kaz05TKb_loGUIlfAYNtXXH0gXjgGhKfA6-CXeJ4Dz82lchnImDYMwhOyh8f-ckboXBu3_98L0GbSIZuZhTmYWBAaALph5qnYuJE_RAjTvKGKl0u8-BpcUufi-3OIeXr4W6vilDo8PhilYEhTgkwsQe4zCs2HCyFt1X5aYzJwglqMKt--QA8gRHsHKe7i8mCcIq6yeGtpamY-T_by5QysDSET9iDiAcf6Wc5BTbPlrUhXJUysLq7-6w1W9zdM7UbPTRW3_BlHxqo3c8X3g8OG9iEofFW6TZ1z6UMuYgB-GB8SGXJ9KVPF-XgzwVxg8EOxHA_IIq23NCISo3kZxEhunViiRHHu_MdrQTPK2tfCPYemycH6yOGnhWQrWtJXWMihE-Ooh65PxTfuvuOyTqIpIAytvr0L07N83AMNGD-5kPjW2xnwfGlIiWrtmjLq_6Wl4VBmSjFMHCXnJaE732jbovVfJIHogHMT-JWN_PEU2oadhpBPJNbeNNSppZ4MrhcUhnrEZ-RkO8LqYmroFdYzqvqZgcT5EN8-pqHUKcPivjloxIv8kp1Y6phK43D-QiS7sI2tc-0c64lCvrEtRz-_UkpCvVEQC3jY88_UI8NNZcld_DP3tikv8mtmCr96vVWOpCXSMMCI21KKAF5astKBd_plInPE1GfAkPuRbjQNCh2nxEHvPuoOUyo7uB5XRDVkikHFMcy4_xzrJfw3wgzU5iPDTV5Zp4-Ddt3XlxPARpagKNt6yM6OdC_8BueuBGfZ5_h3LZCBjeE4AuZ_XvLcxLAUP_1DthSBqVd0LYfaA_zueIzGxUVxVqntpAoMrtTCGMEmYVjdsle86yHFpDm00"
     title="Диаграмма последовательности"
     alt="Диаграмма последовательности">



Обмен информацией происходит через браузер пользователя и веб-сервисы.

Для обмена данными используется формат XML, для всех видов передаваемых сообщений определена [соответствующая схема XSD](https://github.com/allpaykz/allpay-public/tree/develop/webshop-integration/webshop-integration-keypair/src/main/resources/xsd/1.0.0). Для безопасного обмена сообщениями все XML подписываются обеими сторонами. Подпись реализована по стандарту W3C описанными в `XSD` схеме [XmlDSig](https://www.w3.org/TR/xmldsig-core/).
Для запроса на проведение платежа используется XSD схема `WebShopRequest.xsd`, для передачи результата о проведенном платеже используется XSD схема `WebShopResponse.xsd`. Каждое сообщение должно проходить валидацию по соответствующей XSD схеме, все обязательные поля должны быть заполнены по формату.

Используемая кодировка – `UTF-8`

### ПОЛУЧЕНИЕ ЭЦП ДЛЯ ПОДПИСИ ЗАПРОСОВ

Для генерации ключей нужно

1. Авторизоваться мерчантом в системе innopay.
2. В меню "Настройки" выбрать "Управление сертификатами"
3. Нажать "Сгенерировать пару и скачать приватный ключ"

### СЦЕНАРИЙ ПЛАТЕЖА

1. Покупатель формирует заказ на сайте продавца
2. Покупатель выбирает систему Innopay в качестве способа платежа
3. Покупатель попадает на портал Innopay для авторизации платежа
4. Покупатель подтверждает платеж
5. Сумма электронных денег за вычетом предусмотренных комиссий переводятся с электронного кошелька Покупателя на электронный кошелек Мерчанта
6. Innopay сообщает магазину о результате платежа посредством вызова заранее определённого веб-сервиса (URL на сайте продавца)

### ТЕХНИЧЕСКИЕ ДЕТАЛИ ВЗАИМОДЕЙСТВИЯ

Схема взаимодействия онлайн магазина и ПС Innopay

1. Покупатель формирует корзину на сайте магазина
2. Покупатель выбирает ПС Innopay в качестве способа оплаты
3. Сайт магазина формирует HTTP POST запрос, и перенаправляет Покупателя на портал ПС Innopay https://mfs.innopay.kz/mfs/WebShopPayment.xhtml. В параметры `HTTP POST`(form data) запроса должно быть указано два значения:
 * webshopRequest – Запрос в ПС от магазина, XML сообщение WebShopRequest(закодированное в base64).
 * loginName - дополнительное необязательное поле для предзаполненного логина на странице входа.
4. Покупатель авторизуется на портале ПС Innopay.
6. Проверяется подпись `XML`.
7. По полученным XML данным заполняется форма подтверждения платежа.
8. Покупатель подтверждает платеж.
10. ПС отправляет подписанное сообщение XML WebShopResponse на веб-сервис магазина при помощи `HTTP POST` запроса.
11. Покупатель перенаправляется на веб-страницу магазина, указанную в сообщении WebShopRequest
Со стороны магазина для интеграции требуется два веб-сервиса 1) для выдачи запросов WebShopRequest и 2) для получения WebShopResponse.
Ключи для подписи и верификации будут выдаваться ПС Innopay после подписания договора.

### ОПИСАНИЕ ФОРМАТА СООБЩЕНИЙ

#### WebShopRequest(формат xml подписанной и закодированной, передается через браузер клиента)

<details>
 <summary>Пример XML</summary>

```xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<WSReq:WebShopRequest xmlns:WSReq="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd"
                      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                      xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd">
    <WSReq:ShopName>string</WSReq:ShopName>
    <WSReq:InvoiceNumber>string</WSReq:InvoiceNumber>
    <WSReq:Merchant>
        <WSReq:MerchantID>string</WSReq:MerchantID>
        <WSReq:WalletID>string</WSReq:WalletID>
    </WSReq:Merchant>
    <!--Optional:-->
    <WSReq:Cart>
        <!--1 or more repetitions:-->
        <WSReq:Items>
            <WSReq:Code>string</WSReq:Code>
            <WSReq:Name>string</WSReq:Name>
            <!--Optional:-->
            <WSReq:Description>string</WSReq:Description>
            <WSReq:Quantity>1000.00</WSReq:Quantity>
            <WSReq:Cost>1000.00</WSReq:Cost>
        </WSReq:Items>
    </WSReq:Cart>
    <WSReq:TotalCost>1000.00</WSReq:TotalCost>
    <!--Optional:-->
    <WSReq:SuccessLink>string</WSReq:SuccessLink>
    <!--Optional:-->
    <WSReq:FailureLink>string</WSReq:FailureLink>
    <WSReq:TimeoutInSeconds>600</WSReq:TimeoutInSeconds>
    <WSReq:ResponseURL>string2</WSReq:ResponseURL>
    <WSReq:AutoTransaction>false</WSReq:AutoTransaction>
    <Signature xmlns="http://www.w3.org/2000/09/xmldsig#">
        <SignedInfo>
            <CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315#WithComments"/>
            <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
            <Reference URI="">
                <Transforms>
                    <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
                </Transforms>
                <DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/>
                <DigestValue>WvtifmGYsFTzrV9eMVJcSxs2WHQ=</DigestValue>
            </Reference>
        </SignedInfo>
        <SignatureValue>FyvvSKXotxTQ6pzuBY4UWUS8U/upHDHtxFstpCFG2vvi5GeUl8HFo5E3vxOetC26+a3SS9MmAIGa
            DxvcHz2VH4KgwbbyCm/H3kH9XXKBUSYUojpnaUZ4Ton3yo0WUHQ9NjLTBhBrwh9CuwpU7nEC2mUL
            h5POSYjbUcgdliTNwDk=
        </SignatureValue>
    </Signature>
</WSReq:WebShopRequest>
```

</details>

<br />

<details>
 <summary>Пример подписанной XML</summary>
<p>

```xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<WSReq:WebShopRequest xmlns:WSReq="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd"
                      xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                      xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd">
    <WSReq:ShopName>string</WSReq:ShopName>
    <WSReq:InvoiceNumber>string</WSReq:InvoiceNumber>
    <WSReq:Merchant>
        <WSReq:MerchantID>string</WSReq:MerchantID>
        <WSReq:WalletID>string</WSReq:WalletID>
    </WSReq:Merchant>
    <!--Optional:-->
    <WSReq:Cart>
        <!--1 or more repetitions:-->
        <WSReq:Items>
            <WSReq:Code>string</WSReq:Code>
            <WSReq:Name>string</WSReq:Name>
            <!--Optional:-->
            <WSReq:Description>string</WSReq:Description>
            <WSReq:Quantity>1000.00</WSReq:Quantity>
            <WSReq:Cost>1000.00</WSReq:Cost>
        </WSReq:Items>
    </WSReq:Cart>
    <WSReq:TotalCost>1000.00</WSReq:TotalCost>
    <!--Optional:-->
    <WSReq:SuccessLink>string</WSReq:SuccessLink>
    <!--Optional:-->
    <WSReq:FailureLink>string</WSReq:FailureLink>
    <WSReq:ResponseURL>string2</WSReq:ResponseURL>
    <WSReq:TimeoutInSeconds>600</WSReq:TimeoutInSeconds>
    <WSReq:AutoTransaction>false</WSReq:AutoTransaction>
    <Signature xmlns="http://www.w3.org/2000/09/xmldsig#">
        <SignedInfo>
            <CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315#WithComments"/>
            <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
            <Reference URI="">
                <Transforms>
                    <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
                </Transforms>
                <DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/>
                <DigestValue>WvtifmGYsFTzrV9eMVJcSxs2WHQ=</DigestValue>
            </Reference>
        </SignedInfo>
        <SignatureValue>FyvvSKXotxTQ6pzuBY4UWUS8U/upHDHtxFstpCFG2vvi5GeUl8HFo5E3vxOetC26+a3SS9MmAIGa
            DxvcHz2VH4KgwbbyCm/H3kH9XXKBUSYUojpnaUZ4Ton3yo0WUHQ9NjLTBhBrwh9CuwpU7nEC2mUL
            h5POSYjbUcgdliTNwDk=
        </SignatureValue>
    </Signature>
</WSReq:WebShopRequest>
```

</p>
</details>

<br />

1. `WSReq:ShopName` Название магазина, которое будет видеть Покупатель на странице подтверждения платежей. Обязательное для заполнения
2. `WSReq:InvoiceNumber` Номер заказа, поле должно быть уникальным в базе данных магазина. Обязательное для заполнения
3. `WSReq:Merchant` Составное поле, описывающее аккаунт магазина в ПС Innopay. Обязательное для заполнения
 * `WSReq:MerchantID` Идентификатор магазина в ПС. Выдается в момент заключения договора. Обязательное для заполнения
 * `WSReq:WalletID` Идентификатор счета в ПС. На этот счет будут переводится деньги от Покупателя. Выдается в момент заключения договора. Обязательное для заполнения(прим. terminal_id)
4. `WSReq:Cart` Составное поле, описывающее товары в корзине Покупателя.
 * `WSReq:Items` Составное поле. Описание одной товарной позиции
 * `WSReq:Code` Код товара
 * `WSReq:Name` Название товара
 * `WSReq:Description` Описание товара
 * `WSReq:Quantity` Количество товара в соответствующей мере измерения
 * `WSReq:Cost` Стоимость товара
5. `WSReq:TotalCost` Общая сумма к оплате. Обязательное для заполнения
6. `WSReq:TimeOutInSeconds` Таймаут транзакции. Минимальное значение 600, максимальное 86400. Обязательное для заполнения
6. `WSReq:SuccessLink` URL Ссылка магазина, на которую попадёт Покупатель после удачного платежа. Обязательное для заполнения
6. `WSReq:ResponseURL` URL Ссылка магазина, на которую высылается ответ после удачного/неудачного платежа. Обязательное для заполнения
6. `WSReq:ProtocolVersion` Номер протокола, по которому будут обрабатываться ответы на WebshopResponse. [Подробнее](#ВЕРСИИ-ПРОТОКОЛА)
7. `WSReq:FailureLink` URL Ссылка магазина, на которую попадёт Покупатель в случае неудачного платежа. Обязательное для заполнения
8. `WSReq:AutoTransaction` Автономное проведение транзакции. Необходимо выставить значение `true`, параметр устарел и оставлен для совместимости.
8. `Signature` Подпись. Обязательное для заполнения

#### WebShopResponse(формат http запроса от innopay в магазин мерчанта)


<details>
 <summary>Пример XML</summary>

```xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<WSResp:WebShopResponse xmlns:WSResp="http://allpay.kz/xsd/1.0.0/WebShopResponse.xsd"
                        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                        xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopResponse.xsd">
    <WSResp:InvoiceNumber>123456890</WSResp:InvoiceNumber>
    <WSResp:Transaction>
        <WSResp:TransactionId>String</WSResp:TransactionId>
        <WSResp:Status>String</WSResp:Status>
        <WSResp:StatusDescription>String</WSResp:StatusDescription>
    </WSResp:Transaction>
    <Signature xmlns="http://www.w3.org/2000/09/xmldsig#">
        <SignedInfo>
            <CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315#WithComments"/>
            <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
            <Reference URI="">
                <Transforms>
                    <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
                </Transforms>
                <DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/>
                <DigestValue>iN6CHtvVOCF+cbzSp2SarMY/Sf4=</DigestValue>
            </Reference>
        </SignedInfo>
        <SignatureValue>wrCvdbJCV6v2tKwVQp7Iukh3deTOO6kKDePBmcXz69CGo77SW3KxCE0FxltgtKhB0hJ2HLofUaZ2
            BBtqq/l6h8RuPM5hZVgaAWjS+z2k9uLJx1KC9eluBRXKO9rDiafLEqRYQuOdmw8qE9nnuZi9ZtEw
            EmroWD6/xcEdiDMT49s=
        </SignatureValue>
    </Signature>
</WSResp:WebShopResponse>
```

</details>

<br />


<details>
 <summary>Пример подписанной XML</summary>

```xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<WSResp:WebShopResponse xmlns:WSResp="http://allpay.kz/xsd/1.0.0/WebShopResponse.xsd"
                        xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                        xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopResponse.xsd">
    <WSResp:InvoiceNumber>123456890</WSResp:InvoiceNumber>
    <WSResp:Transaction>
        <WSResp:TransactionId>String</WSResp:TransactionId>
        <WSResp:Status>String</WSResp:Status>
        <WSResp:StatusDescription>String</WSResp:StatusDescription>
    </WSResp:Transaction>
    <Signature xmlns="http://www.w3.org/2000/09/xmldsig#">
        <SignedInfo>
            <CanonicalizationMethod Algorithm="http://www.w3.org/TR/2001/REC-xml-c14n-20010315#WithComments"/>
            <SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/>
            <Reference URI="">
                <Transforms>
                    <Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/>
                </Transforms>
                <DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/>
                <DigestValue>iN6CHtvVOCF+cbzSp2SarMY/Sf4=</DigestValue>
            </Reference>
        </SignedInfo>
        <SignatureValue>wrCvdbJCV6v2tKwVQp7Iukh3deTOO6kKDePBmcXz69CGo77SW3KxCE0FxltgtKhB0hJ2HLofUaZ2
            BBtqq/l6h8RuPM5hZVgaAWjS+z2k9uLJx1KC9eluBRXKO9rDiafLEqRYQuOdmw8qE9nnuZi9ZtEw
            EmroWD6/xcEdiDMT49s=
        </SignatureValue>
    </Signature>
</WSResp:WebShopResponse>
```

</details>

<br />

1. `WSResp:InvoiceNumber` Номер заказа магазина. Может отсутствовать в случае ошибок в WebshopRequest полученном от магазина
2. `WSResp:Transaction` Составное поле. Описывает транзакцию
 3. `WSResp:TransactionId` Номер транзакции в ПС Innopay. По этому номеру можно проверить статус транзакции в веб интерфейсе и проводить манипуляции через [веб сервис](https://github.com/allpaykz/documentation/tree/master/transaction-management-soap). Обязательное для заполнения
 4. `WSResp:Status` Статус транзакции. Обязательное для заполнения
 5. `WSResp:StatusDescription` Описание статуса транзакции. Содержит логин пользователя(клиента), который совершает транзакцию, если у мерчанта есть привилегия к просмотру логинов пользователей. Если привилегии нет, то поле остается пустым. Обязательное для заполнения
2. `Signature` Подпись. Обязательное для заполнения

#### WebshopCustomerResponse(формат http ответа, генерируется магазином мерчанта для ответа в innopay, http status должен быть 200)

<details>
 <summary>Пример XML завершенного платежа</summary>

```xml
<?xml version="1.0" encoding="UTF-8"?>
<WSCResp:WebShopCustomerResponse xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd"
                                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                                 xmlns:WSCResp="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd">
    <WSCResp:Status>DONE</WSCResp:Status>
    <WSCResp:Reason></WSCResp:Reason>
</WSCResp:WebShopCustomerResponse>
```

</details>
<br />

<details>
 <summary>Пример XML отклоненного платежа</summary>

```xml
<?xml version="1.0" encoding="UTF-8"?>
<WSCResp:WebShopCustomerResponse xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd"
                                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                                 xmlns:WSCResp="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd">
    <WSCResp:Status>FAIL</WSCResp:Status>
    <WSCResp:Reason>Unknown error</WSCResp:Reason>
</WSCResp:WebShopCustomerResponse>
```

</details>
<br />


<details>
 <summary>Пример XML платежа в ожидании</summary>

```xml
<?xml version="1.0" encoding="UTF-8"?>
<WSCResp:WebShopCustomerResponse xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd"
                                 xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
                                 xmlns:WSCResp="http://allpay.kz/xsd/1.0.0/WebShopCustomerResponse.xsd">
    <WSCResp:Status>PENDING</WSCResp:Status>
    <WSCResp:Reason></WSCResp:Reason>
</WSCResp:WebShopCustomerResponse>
```

</details>
<br />

Пример XML приведён в файле WebShopCustomerResponse.xml.

1. `WSCResp:Status` Статус платежа на интегрирующейся стороне. Значения смотрите в таблице. Обязательное для заполнения
2. `WSCResp:Reason` Описание причины данного статуса. Необходимость заполнения данного поля смотрите в таблице.

|Status  |Reason          |
|--------|----------------|
|DONE    |not required    |
|PENDING |not required    |
|FAIL    |required        |

При отправке [WebShopResponse](https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/main/resources/xsd/1.0.0/WebShopResponse.xsd) интегрирующейся стороне, ПС ждет ответа в формате [WebShopCustomerResponse](https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/main/resources/xsd/1.0.0/WebShopCustomerResponse.xsd). Описание смотрите [здесь](#webshopcustomerresponse)

### ИСПОЛЬЗОВАНИЕ ТЕСТОВОЙ СИСТЕМЫ INNOPAY

Для тестирования сервисов можно подключится к тестовой инфраструктуре ПС Innopay. Запрос на получение доступа к тестовому серверу необходимо отправить на почту techsupport@innopay.kz

### ПРИМЕРЫ РЕАЛИЗАЦИЙ

 - Исходный код демо проектов находится [здесь](https://github.com/allpaykz/allpay-public/tree/develop/webshop-integration)
 - Реализация на java [здесь](https://github.com/allpaykz/allpay-public/tree/develop/webshop-integration/webshop-integration-demo).
 - Реализация на языке php и описание [здесь](https://github.com/allpaykz/allpay-public/tree/develop/webshop-integration/webshop-integration-php-demo)

### Реализация подписи

Для платформ для которых не сущетствует нативной библиотеки для подписи, подпись будет необходимо реализовать самостоятельно. [Здесь](https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-demo/src/main/java/kz/allpay/mfs/restejb/TestWebshopServices.java#L122) находится точка входа для подписи. Этот вызов ведет [сюда](https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/main/java/kz/allpay/mfs/webshop/signature/SignatureUtils.java#L64) и сорсы данного класса(SignatureUtils) можно взять за основу при реализации.

### Пример подписи

Если взять приватный ключ:
https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/test/resources/mockKeys/TEST.priv.pem

и подписать им:
https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/test/resources/WebShopRequest.xml

То получится такой xml:
```
<?xml version="1.0" encoding="UTF-8" standalone="no"?><WSReq:WebShopRequest xmlns:WSReq="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd http://allpay.kz/xsd/1.0.0/WebShopRequest.xsd">
    <WSReq:ShopName>string</WSReq:ShopName>
    <WSReq:InvoiceNumber>string</WSReq:InvoiceNumber>
    <WSReq:Merchant>
        <WSReq:MerchantID>string</WSReq:MerchantID>
        <WSReq:WalletID>string</WSReq:WalletID>
    </WSReq:Merchant>
    <!--Optional:-->
    <WSReq:Cart>
        <!--1 or more repetitions:-->
        <WSReq:Items>
            <WSReq:Code>string</WSReq:Code>
            <WSReq:Name>string</WSReq:Name>
            <!--Optional:-->
            <WSReq:Description>string</WSReq:Description>
            <WSReq:Quantity>1000.00</WSReq:Quantity>
            <WSReq:Cost>1000.00</WSReq:Cost>
        </WSReq:Items>
    </WSReq:Cart>
    <WSReq:TotalCost>1000.00</WSReq:TotalCost>
    <!--Optional:-->
    <WSReq:SuccessLink>string</WSReq:SuccessLink>
    <!--Optional:-->
    <WSReq:FailureLink>string3</WSReq:FailureLink>
    <WSReq:ResponseURL>string2</WSReq:ResponseURL>
    <WSReq:TimeoutInSeconds>600</WSReq:TimeoutInSeconds>
    <WSReq:AutoTransaction>false</WSReq:AutoTransaction>
<Signature xmlns="http://www.w3.org/2000/09/xmldsig#"><SignedInfo><CanonicalizationMethod Algorithm="http://www.w3.org/2001/10/xml-exc-c14n#WithComments"/><SignatureMethod Algorithm="http://www.w3.org/2000/09/xmldsig#rsa-sha1"/><Reference URI=""><Transforms><Transform Algorithm="http://www.w3.org/2000/09/xmldsig#enveloped-signature"/></Transforms><DigestMethod Algorithm="http://www.w3.org/2000/09/xmldsig#sha1"/><DigestValue>zAxQWVotXo8PnKnZzJ+dRIYqKAQ=</DigestValue></Reference></SignedInfo><SignatureValue>FgwFP1Y6VKwLm/ZjRDWOoqVm2j5mnaOqzp20lFfUgUwTQ26uQyUoXZ2LZNmTrCCym7PNjsSN3sQ8
b0BQWI9Z7ILMZsLcLGRraFOq30oEM0nSSdYMHevzpRpxTu7T66nF/TyZ+MPC05ic//PV2Ab+OC+J
ue28zOnbZzWAqYqnVOQ=</SignatureValue></Signature></WSReq:WebShopRequest>
```

Который валидируется таким ключом:
https://github.com/allpaykz/allpay-public/blob/develop/webshop-integration/webshop-integration-keypair/src/test/resources/mockKeys/TEST.pub.pem

