### Оплата Мерчанту с использованием банковской карты (метод MAIN)

![Оплата карточкой](http://www.plantuml.com/plantuml/svg/pLNDQXDH5DxFKnpgHY7n0Ln8mGOHj7RX2umuLMbijQOBTpEfjKY4W1itYlW6j-FSEgHcyWhdl97VFRbsRbDd224B5mcvX_FpVT_voURRGNmuE7hLZpRu1vUIoP0j_sP3_9Mjf7BAXgSmcflyMKQtDgXxb-9-_tNyZkwG--PVy9X9ofLaqVx18A73byzV3EXWzw_VZVZDKHpnDpR8Ll8K_bQ6A3Kc7_Y1BPuPISOLyXMk9i2C2MwfFboH2VnABgDa_ncvGf7FtmMaPT5xp1LikKFHePtUzjQ3xVjHAtO4ympOBf1jNACFg1Fdb22YGz7SKuvHtGBw5B6MF2d_-Aa8Aivb1Fy2tcC5fTaCe4suHCQhjEIuYTQb99v5FzbL4ikgubb-2UcWJGlzOFlFVf3opHqVIMjrEfUyGZcqhO4OSgAyLRhRDOsr3EDAuv4ipeT66Hc2G1OEo-eoVrSzFW4hP6EZONWlD7lKs6oUEJi-9qXG86H8d0DdE2dAOoKzaxcQUtjFMrPRlTR69-UfAw5CmZtHqI6U86UgutMAtxOpNx32joZbSur1ivp_XGTmNfDNhDrmL40kw77hwlj7FSHrgKKCrY-97sYz1TSNHZUTpzHyvi22QHwUn0ASvRq_bD3HYUCEnfL9PDEi-tMibPeSqey1ofRhkjPJqdW7bg7vFzo4rfDmx_6ZdOUz9xsjQ1DGyK_w1m00)

При оплате MAIN-методом пользователь заполняет все данные по карточке при переходе на страницу epay. Запрос осуществляется на следующие url:

url beta: http://mfs.beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdMain

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdMain

В хедере запроса(header) содержатся данные по сертификату мерчанта, которые берутся со страницы "Управление сертификатами":

| |Название поля|Описание|
|-|:-------------:|:------|
|1|X-AP-INT-CertificateNumber|порядковый номер сертификата мерчанта|
|2|Authorization|login pass pairs, передается строка "Basic " с закодированным в Base64 login:pass|
|3|X-AP-INT-RequesterLoginName|логин мерчанта|
|4|Content-Type|header для обозначения типа данных, всегда передается со значением "application/x-www-form-urlencoded; charset=utf-8"|

Технические названия полей, которые передаются как POST-параметры:

| |Название поля|Описание|
|-|:-------------:|:------|
|1|fullPhoneNumber|номер мобильного телефона плательщика|
|2|lang|язык, необязательное поле, по дефолту будет ru|
|3|amount|сумма платежа|
|4|terminal|номер терминала Мерчанта|
|5|comment|назначение платежа, если комментария нет, отправлять 'no'|
|6|rrn|номер транзакции в "Системе Мерчнта(Вы)"|

Значение поля rrn должно быть обязательно уникальным для каждой отдельной транзакции. Если в запросе будет указан rrn старой завершенной транзакции, то вернется ответ завершенной транзакции.

Ответ АПИ содержит следующие поля:

1. status - статус транзакции в системе Allpay: PENDING, COMPLETED, DECLINED
2. userMessage - сообщение пользователю, заполняется при возникновении ошибки
3. developerMessage - сообщение разработчику, заполняется при возникновении ошибки
4. hashStack - код ошибки, заполняется при возникновении ошибки
5. throughPayPendingResult - составное поле, содержит ответ от epay
   1. shouldRedirect - флаг переадресовки пользователя; если true, то нужно переадресовать на epayUrl, если false, то переадресовка не нужна
   2. epayAuthRequest - составное поле, информация по подписыванию запроса на переадресацию по epayUrl
      1. template - страница шаблон для заполнения информации по карточке
      2. email - почта
      3. backLink - ссылка для возвращения со страницы epay
      4. postLink - ссылка для epay, по которой отправляется ответ в систему Allpay)
      5. failureBackLink - ссылка для возвращение со страницы epay при отказе оплаты на странице epay
      6. language - язык
      7. signed_Order_B64 - подпись для запроса в систему epay
   3. epayUrl - ссылка, на которую нужно перейти из системы Мерчанта
   4. relativeConfirmPath - относительный путь ссылки для подтверждения оплаты из системы epay в систему Allpay
   5. epayOrderId - номер транзакции в системе epay|

При возникновении ошибки, ответ системы Allpay содержит следующие поля:

| |Название поля|Описание|
|-|:-------------:|:------|
|1| developerMessage | сообщение для разработчика|
|2| userMessage | сообщение для пользователя, если система Мерчанта(Вы) хотите держать пользователя в курсе ошибки|
|3| error | более развернутое сообщение об ошибке|
|4| errorDescription | описание ошибки|

#### Примеры запроса и ответов:

Запрос через _curl_:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=utf-8' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=70000003005&amount=36&terminal=0077700&comment=test&rrn=test-00110' 'http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdMain?'
```

Ответ 1 (положительный):
```
{
    "status":"PENDING",
    "userMessage":null,
    "developerMessage":null,
    "hashStack":null,
    "throughPayPendingResult":null
}
```

Ответ 1 (отрицательный):
```
{
    "developerMessage":
        "cy.com.netinfo.netteller.exception.integrationrestapi.IntegrationApiAuthorizationException",
    "userMessage":"АПИ интеграции: ошибка авторизации",
    "error":"certificate 1361 was not found",
    "errorDescription":""
}
```

Запрос **необходимо повторить**, пока throughPayPendingResult не будет заполнен или status будет равен DECLINED. При повторном запросе все входящие данные должны остаться неизменными, включая rrn.

Ответ 2 (положительный):
```
{
    "status":"PENDING", 
    "userMessage":null, 
    "developerMessage":null, 
    "hashStack":null, 
    "throughPayPendingResult":{
        "shouldRedirect":true, 
        "epayAuthRequest":{
            "template":"default_mobile.xsl", 
            "email":null, 
            "backLink":"backLink", 
            "postLink":"http://beta.allpay.kz/mfs/webresources/throughPayTransactionManagement/confirm-cashin-main", 
            "failureBackLink":
            "fbl", "language":null, 
            "signed_Order_B64": "PGRvY3VtZW50PjxtZXJjaGFudCBjZXJ0X2lkPSIwMEMxODJCMTg5IiBuYW1lPSJhbGxwYXkiPjxvcmRlciBvcmRlcl9pZD0iNzAwNjI1MiIgYW1vdW50PSIzNiw5NiIgY3VycmVuY3k9IjM5OCIgb3JkZXJ0aW1lPSIyMC4wMi4xOSAxNi4zOS4yNyI+PGRlcGFydG1lbnQgbWVyY2hhbnRfaWQ9IjkyMDYxMTAxIiBhbW91bnQ9IjM2LDk2IiBhYm9uZW50X2lkPSI3MDAwMDAwMzAwNSIvPjwvb3JkZXI+PC9tZXJjaGFudD48bWVyY2hhbnRfc2lnbiB0eXBlPSJSU0EiPkdMZXF0RHhlaWNGQ0FZTmZUQlJ5Z1ZkQjlIeXhCbzF3RzRISWZNQ0d0RGdUeDR5UFREMStmb1E0L0x6SmRqNWhMdDd3cUx6TG1nWjJWQUxOM0h6eW5BPT08L21lcmNoYW50X3NpZ24+PC9kb2N1bWVudD4="
        },
        "epayUrl":"https://testpay.kkb.kz/jsp/process/logon.jsp", 
        "relativeConfirmPath":"throughPayTransactionManagement/confirm-cashin-main", 
        "epayOrderId":"7006252"
    }
}
```
Ответ 2 (отрицательный):
```
{
    "status":"DECLINED",
    "userMessage":"javax.ejb.EJBTransactionRolledbackException",
    "developerMessage":"javax.ejb.EJBTransactionRolledbackException",
    "hashStack":"31296f3a36fbc5c8",
    "throughPayPendingResult":null
}
```
Значит произошла ошибка при валидации транзакции, несоответствие лимитов или тарифов.

При получении положительного ответа необходимо перейти на страницу epay по ссылке epayUrl, передавая POST-запросом данные из epayAuthRequest.