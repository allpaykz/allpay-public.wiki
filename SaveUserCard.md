### Сохранение новой карты

![Сохранение карты](http://www.plantuml.com/plantuml/svg/lLH1pj9G6Do_Ktp1ZIwuW0l3rcCye2Xf1OLYugv0Z34baBWs6czGczPMa7A5UJTotgEaGZH0OluGGlk--OQPRxwsCmtr99oz2bGBtr2QkLaWnoyaWi_8JMG-8C6UXybZV3BnavQqduaEWjVwdJoLgNxh2Gf23YP2PUQgBhM9kfNmH5FnC2LaeKRZq9F06uGo7jnCyqY_cMc5hwYmCqlMSzPZGMQ1zXAvA6GiReIOxnISc8yMHNeUfMBcpH-PfNWqehnHNwmSzHz4hL3mDqNYsdWlEDWsVj-pa95n8IXHdDER-5_qweheUpBrZedwVlSyK6TxCdpnqlcsgAkcKknjgxLpFdxQhGHROYEYA-hO8bSeXOW4Fr1QaNO3E80l1EySAsdCglL74ax4NGlMrJq_68xy1mlH6KrH4PpMYvQOjLktduoCdnWxv_xILlruDM4qZyL55eGrQTGtE9pMlnwaEyXgYeWppeuRZzmnkq1j0Yxlac8tAAWjhTjxUj9_tcTc1FpL_henqE4LNoI_0G00)

Система Allpay позволяет производить оплату из "Системы Мерчанта(Вы)" с помощью сохраненной банковской карты. В системе Allpay хранится только специальный cardId для передачи в систему epay. Запрос на сохранение производится на url:

url beta: http://mfs.beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/saveNewCard?lang=ru

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiCardManagementService/saveNewCard?lang=ru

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

Ответ АПИ содержит следующие поля:
1. shouldRedirect (флаг переадресовки пользователя; если true, то нужно переадресовать на epayUrl, если false, то переадресовка не нужна)
2. epayAuthRequest (составное поле, информация по подписыванию запроса на переадресацию по epayUrl)
   1. template (страница шаблон для заполнения информации по карточке)
   2. email (почта)
   3. backLink (ссылка для возвращения со страницы epay)
   4. postLink (ссылка для epay, по которой отправляется ответ в систему Allpay) 
   5. failureBackLink (ссылка для возвращение со страницы epay при возникновении ошибки на странице epay)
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
|3| stackHash | код ошибки|

#### Примеры запроса и ответов:

Запрос:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=UTF-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=77072734954' 'http://beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/saveNewCard?lang=ru'
```

Ответ (положительный):
```
{
   "shouldRedirect":true,
   "epayAuthRequest":{
      "template":"default_mobile.xsl",
      "email":"fallen.s4e@gmail.com",
      "backLink":"backLink",
      "postLink":"http://alpha.allpay.kz/mfs/webresources/PublicApi/epay/savedcard/confirm",
      "failureBackLink":"fbl",
      "language":"rus",
      "signed_Order_B64":"PGRvY3VtZW50PjxtZXJjaGFudCBjZXJ0X2lkPSIwMEMxODJCMTg5IiBuYW1lPSJhbGxwYXkiPjxvcmRlciBvcmRlcl9pZD0iNzAwNjY1MSIgYW1vdW50PSIwIiBjdXJyZW5jeT0iMzk4Ij48ZGVwYXJ0bWVudCBtZXJjaGFudF9pZD0iOTIwNjExMDEiIGFtb3VudD0iMCIgYWJvbmVudF9pZD0iNzcwNzI3MzQ5NTQiIGFwcHJvdmU9IjAiLz48L29yZGVyPjwvbWVyY2hhbnQ+PG1lcmNoYW50X3NpZ24gdHlwZT0iUlNBIj5yWWFkNG94NWVBdTRWendCa3BGaTFVUHIvUTJOZnMzRDBXOFNkNjRNVkhDVURTMWVOZHpYR3lrdUJqeCtxREV3SzR3UU9YenhxU1VUbFlicHNRaWFxUT09PC9tZXJjaGFudF9zaWduPjwvZG9jdW1lbnQ+"
   },
   "epayUrl":"https://testpay.kkb.kz/jsp/hbpay/logon.jsp",
   "relativeConfirmPath":"PublicApi/epay/savedcard/confirm",
   "epayOrderId":null
}
```

Ответ (отрицательный):
```
{
   "developerMessage":"UserNotFoundException",
   "userMessage":"Произошла ошибка",
   "stackHash":"8a8c0bf6"
}
```

Поле _shouldRedirect_ сожержит true, значит необходимо перенаправить пользователя на страницу epay по _epayUrl_, данные из epayAuthRequest передаются как параметры POST-запроса.

После внесения всех данных по карте, будет произведен тестовый платеж,сумма до 100тг будет списана с карты и после возвращена обратно. 

Проверить наличие карты можно через [АПИ получения карт](https://github.com/allpaykz/allpay-public/wiki/ReceiveUserCards). Если карта уже была привязана к пользователю, то новой записи не будет.