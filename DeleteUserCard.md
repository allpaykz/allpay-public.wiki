### Удаление сохраненной карты

![Удаление карты](http://www.plantuml.com/plantuml/svg/SoWkIImgAStDuLAwiF32ZekD5vikRBsmvy86XGjpBcozs72n_SA62tk1WXiqBaowsAsffA1hfv2OarEGMAbWfP2IcfDQagfmOJjGqVwB3HVsNMpaWahg0jKHQoJ2e7r0uKr0HKqw2YL5fQbS3gbvAK370G00)

Система Allpay позволяет производить оплату из "Системы Мерчанта(Вы)" с помощью сохраненной банковской карты. В системе Allpay хранится только специальный cardId для передачи в систему epay. Для удаления привязки карты в системе Allpay производится запрос на удаление по url:

url beta: http://mfs.beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/deleteSavedCard

url prod: http://mfs.allpay.kz/mfs/webresources/integrationApiCardManagementService/deleteSavedCard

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
|7| cardId | специальный номер для карточки в системе epay|

Ответ АПИ содержит следующие поля:

||Название поля|Описание|
|-|:----------:|:-------|
|1| userMessage | сообщение для пользователя|
|2| developerMessage | сообщение для разработчика, true если удаление прошло успешно|

При возникновении ошибки, ответ системы Allpay содержит следующие поля:

||Название поля|Описание|
|-|:----------:|:-------|
|1| developerMessage | сообщение для разработчика|
|2| userMessage | сообщение для пользователя, если система Мерчанта(Вы) хотите держать пользователя в курсе ошибки|
|3| stackHash | код ошибки|

#### Примеры запроса и ответов:

Запрос:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=UTF-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=77072734954' 'http://alpha.allpay.kz/mfs/webresources/integrationApiCardManagementService/deleteSavedCard?lang=ru&cardId=900000016366'
```

Ответ (положительный):
```
{
  "userMessage": "Карта удалена",
  "developerMessage": "true"
}
```

Ответ (отрицательный):
```
{
  "developerMessage": "EpayCardNotFoundException",
  "userMessage": "Карта пользователя 77072734954 не найдена",
  "stackHash": "8a8c0bf6"
}
```