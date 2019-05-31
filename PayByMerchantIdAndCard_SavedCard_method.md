### Оплата Мерчанту с использованием сохраненной банковской карты (метод SAVEDCARD)

![Оплата карточкой](http://www.plantuml.com/plantuml/svg/pLLBRXD14DtFAKfX0vB30LYWICH2I12ou0A3c02AII0u2tOp3W4X8rbYmmQ4k45dS2UZ1BUlyFf6L1UbJDjcHfRb1GjRwdPztdlrghtrjfyUzOzVzP8D_4Jb2p-0nMyOmZTOd_kFC9ZmfRc9BtvuQuCsxrBQwxrEtz4T2j-uWC7Kvt2-I0uE-naTlNp-ea-7UwHnDz8tnsc2xp1ShS84XYiFkDM8DF43B1yByWKSrnk7dgZuTmxBvH2QN79SXIh93fvHQ9He_Ks6j2nwnUpuhWmeEhJRtTb-i7C_QSNEoPZ2uOghZMhq4NL2IHbdT2Y1HFeJxcuP-eHpBIafFVmI10wb7tBycAD70agg6PIuHCKLPsdvaoPQrv8eYrws9oIMLKLPVetfy9ZcvW7xptcGy2q37v_NwdIkUKLow5XhCVofy1RfRjSqrc76rUoHpVj3iemVC84YDilgClyGFJxZ8iW68sbydXlsi77Oc8Px_fp2OSmf0qB9E6Ed28-LzCp-ghc__xHbjILgZNoOXogUurpSOGEhAQwqtddD9TEXwkGLQpsoratMG-H9RRM8mQhdnP-wsel-byN5cLoVYK-6AECNRWn7_hs-Uq6c2LpO_nbZmJJBk8ZLoLL0-Yb2sV9OhlLbQ5phPMZ-3olUkk7t7Z_QVTXzqjrEjXWg_p7-0G00)

При оплате SAVEDCARD-методом пользователь видит уже заполненные поля по карточке, кроме CVC2/CVV2 при переходе на страницу epay. Запрос осуществляется на следующие url:

url beta: http://mfs.beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdSavedCard

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantIdSavedCard

В хедере запроса(header) содержатся данные по сертификату мерчанта, которые берутся со страницы "Управление сертификатами":

||Название поля|Описание|
|-|:----------:|:-------|
|1| X-AP-INT-CertificateNumber | порядковый номер сертификата мерчанта|
|2| Authorization | login pass pairs, передается строка "Basic " с закодированным в Base64 login:pass|
|3| X-AP-INT-RequesterLoginName | логин мерчанта|
|4| Content-Type | header для обозначения типа данных, всегда передается со значением "application/x-www-form-urlencoded; charset=utf-8"|

Технические названия полей, которые передаются как POST-параметры:

||Название поля|Описание|
|-|:----------:|:-------|
|1| fullPhoneNumber | номер мобильного телефона плательщика|
|2| lang | язык, необязательное поле по дефолту будет ru|
|3| amount | сумма платежа|
|4| terminal | номер терминала Мерчанта|
|5| comment | назначение платежа, если комментария нет, отправлять 'no'|
|6| rrn | номер транзакции на стороне "Системы Мерчанта(Вы)"|
|7| cardId | специальный номер для карточки в системе epay|

Значение поля rrn должно быть обязательно уникальным для каждой отдельной транзакции. Если в запросе будет указан rrn старой завершенной транзакции, то вернется ответ завершенной транзакции.

Система Allpay не хранит карточки пользователей, а только их маски, например _444444-xx-xxxx-4444_, и специальные cardId, получаемые от системы epay. Ознакомиться с сохранением, удалением и получением cardId можно на следующих страницах:
1. [Сохранение карты](https://github.com/allpaykz/allpay-public/wiki/SaveUserCard) 
2. [Удаление карты](https://github.com/allpaykz/allpay-public/wiki/DeleteUserCard)
3. [Получение списка карт](https://github.com/allpaykz/allpay-public/wiki/ReceiveUserCards)

Ответ АПИ содержит следующие поля:
1. status (статус транзакции в системе Allpay: PENDING, COMPLETED, DECLINED)
2. userMessage (сообщение пользователю, заполняется при возникновении ошибки)
3. developerMessage (сообщение разработчику, заполняется при возникновении ошибки)
4. hashStack (код ошибки, заполняется при возникновении ошибки)
5. throughPayPendingResult (составное поле, содержит ответ от epay)
   1. shouldRedirect (флаг переадресовки пользователя; если true, то нужно переадресовать на epayUrl, если false, то переадресовка не нужна)
   2. epayAuthRequest (составное поле, информация по подписыванию запроса на переадресацию по epayUrl)
      1. template (страница шаблон для заполнения информации по карточке)
      2. email (почта)
      3. backLink (ссылка для возвращения со страницы epay)
      4. postLink (ссылка для epay, по которой отправляется ответ в систему Allpay) 
      5. failureBackLink (ссылка для возвращение со страницы epay при отказе оплаты на странице epay)
      6. language (язык)
      7. signed_Order_B64 (подпись для запроса в систему epay)
   3. epayUrl (ссылка, на которую нужно перейти из системы Мерчанта)
   4. relativeConfirmPath (относительный путь ссылки для подтверждения оплаты из системы epay в систему Allpay)
   5. epayOrderId (номер транзакции в системе epay)

При возникновении ошибки, ответ системы Allpay содержит следующие поля:

||Название поля|Описание|
|-|:----------:|:-------|
|1| developerMessage | сообщение для разработчика|
|2| userMessage | сообщение для пользователя, если система Мерчанта(Вы) хотите держать пользователя в курсе ошибки|
|3| error | более развернутое сообщение об ошибке|
|4| errorDescription | описание ошибки)|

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