### Оплата Мерчанту с использованием сохраненной банковской карты без 3DSecure (метод SAVED_CARD_NO3DSECURE)

![Оплата сохраненной картой без 3DSecure](http://www.plantuml.com/plantuml/svg/pLJDRjD06BplKtmg5v1I7e03gaGZX0Ib1rx021TGJGl5FN2pKtw4WbI92nSGuWssnWOh8PjNc7qZPZShimb9526Gk2JQpzyttypis3lFy-GaFtsIgIryGMjBEq237z22ZsXiOTz0OyAYleptTdXbIxQlIv9bJvCNSatSBxwpOseB65kge-CybPF73n_bSdmG-kHIykmqKVW4JRGM4sWY3xZgNCBWQpGybc9B6EBLRYTQFcTRuGzkoOXzBLgL7ZqGjqW5_6rIsfHzu6nOgnoBdkptztPlxTrKQxbp65COZ8bsth6FfGigIJdH4pNhj6VStf3wXBED157XyDKpCAZiaFqrkud6aaVJg312IyHvMVPibQpEag0YIm-SY8rT2Ie_n79uJGltWMRfVOZNMpaznExSwNMwvktWjKPcs5TUjxVkQYVZhuJnp-AHBkR3Jsaxe83oLrXIZnolFpoy7ysjZLCuHCPeDpChr06Ym3VKQ8BndKdCr--NuDE32r--y6I7gEBNh8OH-pAyV6FxZl_6XN1E7RJ2PnZtdD368NZ3U5x2rVYIO_esOhaq8VyYdYkpjOdC_o1dQsDsu-wT_TlzU_rTjKEg_3h_1000)

При оплате SAVED_CARD_NO3DSECURE-методом пользователю не нужно переходить на страницу epay. Запрос осуществляется на следующие url:

url beta: http://mfs.beta.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantId

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiThroughPayService/createTransactionForPayByMerchantId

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
   2. epayAuthRequest (пустое поле, составное поле, информация по подписыванию запроса на переадресацию по epayUrl)
   3. epayUrl (пустое поле, ссылка, на которую нужно перейти из системы Мерчанта)
   4. relativeConfirmPath (пустое поле, относительный путь ссылки для подтверждения оплаты из системы epay в систему Allpay)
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