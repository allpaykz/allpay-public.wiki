### Оплата Мерчанту с использованием банковской карты (редактируется)

![Оплата карточкой](http://www.plantuml.com/plantuml/svg/pLNDQXDH5DxFKnpgHY7n0Ln8mGOHj7RX2umuLMbijQOBTpEfjKY4W1itYlW6j-FSEgHcyWhdl97VFRbsRbDd224B5mcvX_FpVT_voURRGNmuE7hLZpRu1vUIoP0j_sP3_9Mjf7BAXgSmcflyMKQtDgXxb-9-_tNyZkwG--PVy9X9ofLaqVx18A73byzV3EXWzw_VZVZDKHpnDpR8Ll8K_bQ6A3Kc7_Y1BPuPISOLyXMk9i2C2MwfFboH2VnABgDa_ncvGf7FtmMaPT5xp1LikKFHePtUzjQ3xVjHAtO4ympOBf1jNACFg1Fdb22YGz7SKuvHtGBw5B6MF2d_-Aa8Aivb1Fy2tcC5fTaCe4suHCQhjEIuYTQb99v5FzbL4ikgubb-2UcWJGlzOFlFVf3opHqVIMjrEfUyGZcqhO4OSgAyLRhRDOsr3EDAuv4ipeT66Hc2G1OEo-eoVrSzFW4hP6EZONWlD7lKs6oUEJi-9qXG86H8d0DdE2dAOoKzaxcQUtjFMrPRlTR69-UfAw5CmZtHqI6U86UgutMAtxOpNx32joZbSur1ivp_XGTmNfDNhDrmL40kw77hwlj7FSHrgKKCrY-97sYz1TSNHZUTpzHyvi22QHwUn0ASvRq_bD3HYUCEnfL9PDEi-tMibPeSqey1ofRhkjPJqdW7bg7vFzo4rfDmx_6ZdOUz9xsjQ1DGyK_w1m00)

#### Предусловия
1. Мерчант зарегистрирован в системе Allpay
2. Мерчанту присвоена ИД  терминала в системе Allpay
3. Клиент-Плательщик(далее Плательщик) имеет банковскую карту с достаточным для оплаты суммой денежных средств. Плательщик выполнил вход в личный кабинет в интернет-портале Мерчанта

#### Основной бизнес сценарий
1. Клиент-плательщик нажимает на кнопку «Оплатить» и выбирает метод «Банковская карта», при этом в системе Мерчанта известна сумма платежа.
2. Система Мерчанта вызывает API Allpay и передает следующие параметры:
* № мобильного телефона плательщика
* Язык (необ., по дефолту будет ru)
* Сумма платежа
* ИД терминала Мерчанта 
* Назначение платежа
* Rrn транзакции
3. Allpay проверяет заведен ли кошелек (реальный или фоновый) на указанный номер мобильного телефона. Если фонового нет, заводит фоновый. 
4. Allpay генерирует № транзакции Allpay, блокирует Сумму платежа на кошельке агента. 
5. Allpay возвращает в Систему Мерчанта ответ, содержащий URL для вызова Epay и дополнительные параметры (postLink, backLink, failureBackLink). Система создает платеж со статусом «В обработке» и переадресует плательщика на страницу Epay. 
При этом в Epay передаются следующие данные:
* № терминала;
* № транзакции Allpay;
* Email плательщика;
* Сумма платежа;
* Success link (ссылку для переадресации плательщика при успешном выполнении платежа);
* Fail link (ссылку для переадресации плательщика при ошибке при выполнении платежа);
* Post link (ссылка по которой Epay вернет результат в Allpay).
6. Epay открывает страницу для заполнения данных банковской карты плательщика.
7. Плательщик указывает данные банковской карты с которой будут сниматься денежные средства: 
* ФИО владельца банковской карты
* Номер банковской карты
* Срок действия банковской карты – месяц/год
* CVV2/CVC2
* Email плательщика – заполнятся автоматически, если данные известны
* Контактный телефон плательщика (необязательное поле)
8. Плательщик нажимает на кнопку «Оплатить» на странице в Epay.
9. Epay проверяет данные и переадресует (открывает) плательщика на страницу подтверждения платежа 3D Secure или SMS кодом (в зависимости от банка, в котором выпущена карта плательщика) 
10. Плательщик вводит 3D Secure или получает SMS, вводит SMS, для подтверждения платежа и нажимает на кнопку «Далее». 
11. Epay проверяет 3D Secure или SMS код.
12. Epay отправляет ответ об успешном окончании транзакции оплаты в Allpay (Post link) и переадресует плательщика на страницу с сообщением об передаче платежа в обработку (Success link).
13. Allpay принимает ответ от Epay через Post link. 
14. Allpay отправляет запрос с rrn платежа в систему Мерчанта о том, что деньги в блоке. И ожидает ответ на дальнейшие действие. 
15. Система Мерчанта отвечает, что транзакцию можно завершать. 
16. Allpay переводит заблокированные деньги с кошелька Агента на кошелек Клиента-плательщика. 
17. Allpay переводит деньги с кошелька плательщика на кошелек Мерчанта 
18. Allpay отправляет запрос в систему Epay с подтверждением завершения транзакции оплаты (перевод денег с карты плательщика на счет банка Allpay в Epay).
19. Epay завершает транзакцию оплаты и высылает ответ в Allpay.
20. Allpay меняет статус платежа на «Успешно выполнено».
21. Выполнение сценария завершается.

#### Техническая реализация API

Используется 3 типа API для вызова в пункте 2(Основной бизнес сценарий). Выбор зависит от 3 типов оплаты карточкой: MAIN(основной, когда пользователь вводит все данные по карточке), SAVED_CARD(используется сохраненная карточка), SAVED_CARD_NO3DSECURE(используется сохраненная карточка без 3D Secure).

Все АПИ в хедере(header) запроса содержат данные по сертификату мерчанта, которые берутся со страницы "Управление сертификатами":
1. X-AP-INT-CertificateNumber (порядковый номер сертификата мерчанта)
2. Authorization (login pass pairs, закодированный в Base64 как login:pass)
3. X-AP-INT-RequesterLoginName (логин мерчанта)
4. Content-Type (header для обозначения типа данных, всегда передается со значением "application/x-www-form-urlencoded; charset=utf-8")

При возникновении ошибки, ответ системы Allpay содержит следующие поля:
1. developerMessage (сообщение для разработчика)
2. userMessage (сообщение для пользователя, если система Мерчанта(Вы) хотите держать пользователя в курсе ошибки)
3. error (более развернутое сообщение об ошибке)
4. errorDescription (описание ошибки)

#### 1. API с MAIN-методом для вызова в пункте 2(Основной бизнес сценарий)

url beta: http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdMain

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdMain

При оплате данным АПИ, основной сценарий остается без изменений.

Передаваемые параметры такие же как в пункте 2. 

Технические названия полей:
* _fullPhoneNumber_ (№ мобильного телефона плательщика)
* _lang_ (Язык (необ., по дефолту будет ru))
* _amount_ (Сумма платежа)
* _terminal_ (ИД терминала Мерчанта)
* _comment_ (Назначение платежа, если комментария нет, отправлять 'no')
* _rrn_ (Rrn транзакции)

Значение поля rrn должно быть обязательно уникальным для каждой отдельной транзакции. Если в запросе будет указан rrn старой завершенной транзакции, то вернется ответ завершенной транзакции.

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

Запрос **необходимо повторить**, т.к. throughPayPendingResult=null и статус равен "Pending". Запрос повторяется до тех пор пока throughPayPendingResult не будет равно null, или запрос не отклонится из-за невозможности создания транзакции. В случае отклонения status будет равен DECLINED. При повторном запросе все данные должны остаться неизменными, включая rrn.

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

#### 2. API с SAVED_CARD-методом для вызова в пункте 2(Основной бизнес сценарий)

url beta: http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdSavedCard

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdSavedCard

Передаваемые параметры такие же как в пункте 2, только добавляется поле cardId. 
CardId можно получить через АПИ предоставления сохраненных карточек. Ознакомиться с АПИ можно [здесь](https://github.com/allpaykz/allpay-public/wiki/ReceiveUserCards)

Технические названия полей:
* fullPhoneNumber (№ мобильного телефона плательщика)
* lang (Язык (необ., по дефолту будет ru))
* amount (Сумма платежа)
* terminal (ИД терминала Мерчанта)
* comment (Назначение платежа, если комментария нет, отправлять 'no')
* rrn (Rrn транзакции)
* cardId (специальный номер для карточки в системе epay)

Значение поля rrn должно быть обязательно уникальным для каждой отдельной транзакции. Если в запросе будет указан rrn старой завершенной транзакции, то вернется ответ завершенной транзакции.

#### Примеры запроса и ответов:

Запрос:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=utf-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=70000003005&amount=36&terminal=0077700&comment=test&rrn=test-001347&cardId=900000016060' 'http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdSavedCard?lang=ru'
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
    "developerMessage":"cy.com.netinfo.netteller.exception.integrationrestapi.IntegrationApiAuthorizationException",
    "userMessage":"АПИ интеграции: ошибка авторизации",
    "error":"certificate 1361 was not found",
    "errorDescription":""}
```

Запрос **необходимо повторить**, т.к. throughPayPendingResult=null и статус равен "Pending". Запрос повторяется до тех пор пока throughPayPendingResult не будет равно null, или запрос не отклонится из-за невозможности создания транзакции. В случае отклонения status будет равен DECLINED. При повторном запросе все данные должны остаться неизменными, включая rrn.

Ответ 2 (положительный):
```
{
    "status":"PENDING","userMessage":null,
    "developerMessage":null,
    "hashStack":null,
    "throughPayPendingResult":{
        "shouldRedirect":true,
        "epayAuthRequest":{
            "template":"default_mobile.xsl",
            "email":null,
            "backLink":"backLink",
            "postLink":"http://beta.allpay.kz/mfs/webresources/throughPayTransactionManagement/confirm-cashin-savedcard",
            "failureBackLink":"fbl",
            "language":null, 
            "signed_Order_B64":
"PGRvY3VtZW50PjxtZXJjaGFudCBjZXJ0X2lkPSIwMEMxODJCMTg5IiBuYW1lPSJhbGxwYXkiPjxvcmRlciBvcmRlcl9pZD0iNzAwNjI5NyIgYW1vdW50PSIzNiw5NiIgY3VycmVuY3k9IjM5OCIgb3JkZXJ0aW1lPSIyMC4wMi4xOSAxNy4zOS4zMSI+PGRlcGFydG1lbnQgYW1vdW50PSIzNiw5NiIgYWJvbmVudF9pZD0iNzAwMDAwMDMwMDUiIG1haW49IjkyMDYxMTAxIiBiZW5lZj0iOTIwNjExMDEiIGNhcmRfaWQ9IjkwMDAwMDAxNjA2MCIvPjwvb3JkZXI+PC9tZXJjaGFudD48bWVyY2hhbnRfc2lnbiB0eXBlPSJSU0EiPnNBWmRhUlEyZVN3aHZLMXZtdTFxcDNobCtHMm9PdGRYOWgxelBwTTJwM2pMQSszR1hweU96VmFXOWRNM3RWYzJVQkx2V2N2ajBUbFNrTzhvQ1BhMGFRPT08L21lcmNoYW50X3NpZ24+PC9kb2N1bWVudD4="
        },
        "epayUrl":"https://testpay.kkb.kz/jsp/payment/logon.jsp",
        "relativeConfirmPath":"throughPayTransactionManagement/confirm-cashin-savedcard",
        "epayOrderId":"7006297"
    }
}
```

Ответ 2 (отрицательный):
```
{
    "status":"DECLINED",
    "userMessage":"Не удалось получить список карт абонента : unknown",
    "developerMessage":"cy.com.netinfo.netteller.exception.epay.EpayCardListExtractionException",
    "hashStack":"48851ebd0569f66b",
    "throughPayPendingResult":null
}
```

#### 3. API с SAVED_CARD_NO3DSECURE-методом для вызова в пункте 2(Основной бизнес сценарий)

url beta: http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantId

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantId

Передаваемые параметры такие же как в пункте 2, только добавляется поле cardId. CardId можно получить через АПИ предоставления сохраненных карточек. Ознакомиться с АПИ можно [здесь](https://github.com/allpaykz/allpay-public/wiki/ReceiveUserCards)

Технические названия полей:
* fullPhoneNumber (№ мобильного телефона плательщика)
* lang (Язык (необ., по дефолту будет ru))
* amount (Сумма платежа)
* terminal (ИД терминала Мерчанта)
* comment (Назначение платежа, если комментария нет, отправлять 'no')
* rrn (Rrn транзакции)
* cardId (специальный номер для карточки в системе epay)

Значение поля rrn должно быть обязательно уникальным для каждой отдельной транзакции. Если в запросе будет указан rrn старой завершенной транзакции, то вернется ответ завершенной транзакции.

#### Примеры запроса и ответов:

Запрос:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=utf-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=70000000029&amount=100&terminal=00700&comment=no&rrn=test-001351&cardId=900000015583' 'http://beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantId?lang=ru'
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
    "developerMessage":"EpayCardNotFoundException",
    "userMessage":"Карта пользователя 70000000029 не найдена",
    "stackHash":"b6983176"
}
```

Запрос **необходимо повторить**, т.к. throughPayPendingResult=null и статус равен "Pending". Запрос повторяется до тех пор пока throughPayPendingResult не будет равно null, или запрос не отклонится из-за невозможности создания транзакции. В случае отклонения status будет равен DECLINED. При повторном запросе все данные должны остаться неизменными, включая rrn.

Ответ 2 (положительный):
```
{
    "status":"PENDING","userMessage":null,
    "developerMessage":null,
    "hashStack":null,
    "throughPayPendingResult":{
        "shouldRedirect":false,
        "epayAuthRequest":null,
        "epayUrl":null,
        "relativeConfirmPath":null,
        "epayOrderId":"7006331"
    }
}
```

Далее запросов в epay делать не нужно, поле shouldRedirect будет false при оплате по No3DSecure.