Основные принципы и диаграмма [здесь](https://github.com/allpaykz/allpay-public/wiki/TerminalPayment)

### Запрос pay

Пример запроса на тестовый сервер(bash):

```
RRN=$(uuidgen)
curl -X POST --header 'Content-Type: application/x-www-form-urlencoded; charset=UTF-8' --header 'Accept: application/json' --header 'X-AP-INT-CertificateNumber: 2675' --header 'Authorization: Basic dXNlcjE6cGFzczE=' --header 'X-AP-INT-RequesterLoginName: 90693415' -d 'clientLoginName=77072734954&amount=10&valueDate=1458028247000&rrn='"$RRN" 'https://portal.beta.innopay.kz/mfs/webresources/smartQala/cashIn'
```

Теперь каждое поле по отдельности(кроме стандартных):

Headers:

    X-AP-INT-CertificateNumber: 2675 - хедер авторизации. Выдается аналитиками allpay
    Authorization: Basic dXNlcjE6cGFzczE= - хедер авторизации. Выдается аналитиками allpay
    X-AP-INT-RequesterLoginName: 90693415 - хедер авторизации. Выдается аналитиками allpay

form-data:

    loginName=77072734954 - логин клиента чей счет необходимо пополнить
    amount=10 - сумма пополнения(ту которую внес пользователь)
    valueDate=1458028247000 - дата unix time stamp в миллисекундах
    rrn='"$RRN" - уникальный номер транзакции(в виде integer или uuid)

### Запрос check

Запрос аналогичен запросу pay отличие в ссылке:
Вместе /mfs/webresources/smartQala/cashIn, необходимо отправлять запрос на /mfs/webresources/smartQala/cashInCheck
Поле amount в запросе check - опционально.