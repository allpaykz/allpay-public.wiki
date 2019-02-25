### Получение сохраненых карт пользователя allpay

Для получения данных по карточкам пользователя, необходимо сделать запрос в систему allpay. В ответ будут предоставлены маски карточек вида _444444-xx-xxxx-4444_ и их специальные id в системе epay. Система allpay не хранит напрямую данные по карточкам клиента, при сохранении карточек система epay высылает системе allpay специальные id.

Запрос делается на следующие url:
beta:http://beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/getUserCards

prod:http://mfs.allpay.kz/mfs/webresources/integrationApiCardManagementService/getUserCards

В хедере(header) запроса содержатся данные по сертификату мерчанта, которые берутся со страницы "Управление сертификатами":

1. X-AP-INT-CertificateNumber (порядковый номер сертификата мерчанта)
2. Authorization (login pass pairs, закодированный в Base64 как login:pass)
3. X-AP-INT-RequesterLoginName (логин мерчанта)
4. Content-Type (header для обозначения типа данных, всегда передается со значением "application/x-www-form-urlencoded; charset=utf-8")

АПИ передает один обязательный пост параметр, техническое название поля:
1. _fullPhoneNumber_ (номер телефона пользователя в системе allpay)
2. _lang_ (язык (необ., по дефолту будет ru))

Примеры запроса и ответов:

Запрос:
```
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=UTF-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 1361' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 76741072' -d 'fullPhoneNumber=77014203007' 'http://beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/getUserCards?lang=ru'
```

Ответ (положительный):
```
{
  "cards":[
    {
      "cardID":"900000015894",
      "cardMask":"444444-xx-xxxx-4444"
    }
  ]
 }
```

Ответ (отрицательный):
```
{
  "developerMessage": "cy.com.netinfo.netteller.exception.integrationrestapi.IntegrationApiAuthorizationException",
  "userMessage": "АПИ интеграции: ошибка авторизации",
  "error": "Unexpected login name, given:72222222221",
  "errorDescription": ""
}
```