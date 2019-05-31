### Описание взаимодействия для оплаты через терминалы - снятие через клиентский токен

English documentation is [here](https://docs.google.com/document/d/1qvnIg0pD-IP8gtnqC57RiFvD4ZeiOk82TGtqg3P492Y/edit?usp=sharing)

Адрес на [бете](http://mfs.beta.allpay.kz/allpay-public-soap/CashOutTransactionManagementService?wsdl) и [боевая](http://mfs.allpay.kz/allpay-public-soap/CashOutTransactionManagementService?wsdl)

### 1.1 Пример запроса на проверку возможности проведения транзакции (checkCashOut)

Для проверки, Терминал отправляет запрос проверки транзакции, содержащий следующую информацию:

* номер телефона клиента (техническое имя поля: fromUserName);
* сумма (техническое имя поля: amount).

Поле amount является необязательным. Если amount передан, то эта сумма используется при валидации, в противном случае используется минимальная сумма(200 тг, минимальная возможная купюра для терминала).

Пример запроса:
```
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
   <soapenv:Header/>
   <soapenv:Body>
      <ns:checkCashOut>
         <!--Optional:-->
         <CashOutCheckRequest>
            <header>
               <!--Optional:-->
               <lang>ru</lang>
               <timestamp>2019-01-09T11:20:22.414+06:00</timestamp>
               <requester>20538090</requester>
               <!--Optional:-->
               <token>?</token>
            </header>
            <fromUserName>71239877788</fromUserName>
            <!--Optional:-->
            <amount>100</amount>
         </CashOutCheckRequest>
      </ns:checkCashOut>
   </soapenv:Body>
</soapenv:Envelope>
```

### 1.2 Пример ответа на проверку возможности проведения транзакции (checkCashOut)

Положительный ответ содержит статус равный 0. Пример:

```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:checkCashOutResponse xmlns:ns2="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
         <return>
            <header>
               <userMessage>Done</userMessage>
               <developerMessage>Ok</developerMessage>
               <status>0</status>
               <timestamp>2019-01-21T10:48:11.564+06:00</timestamp>
            </header>
         </return>
      </ns2:checkCashOutResponse>
   </soap:Body>
</soap:Envelope>
```

Отрицательный ответ представляет собой стандартный soapFault. Пример:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <soap:Fault>
         <faultcode>soap:Client</faultcode>
         <faultstring>cy.com.netinfo.netteller.exception.account.AccountNotFoundException</faultstring>
         <detail>
            <developerMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">cy.com.netinfo.netteller.exception.account.AccountNotFoundException</developerMessage>
            <userMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">cy.com.netinfo.netteller.exception.account.AccountNotFoundException</userMessage>
            <stackHash xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1"/>
         </detail>
      </soap:Fault>
   </soap:Body>
</soap:Envelope>
```

### 2.1 Пример запроса на снятие (createCashOut)
Для снятие, Терминал отправляет запрос, содержащий следующую информацию:

* номер телефона клиента (техническое имя поля: fromUserName);
* сумма (техническое имя поля: amount).
* RRN (техническое имя поля: GUID)
* клиентский токен (техническое имя поля: token)
В запросе имеется два поля с именем token, заполнять необходимо только поле в основном теле CashOutRequest. Поле token в header-е является необязательным.

Пример:
```
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
   <soapenv:Header/>
   <soapenv:Body>
      <ns:createCashOut>
         <!--Optional:-->
         <CashOutRequest>
            <header>
               <!--Optional:-->
               <lang>ru</lang>
               <timestamp>2019-01-18T11:20:22.414+06:00</timestamp>
               <requester>20538090</requester>
               <!--Optional:-->
               <token>?</token>
            </header>
            <fromUserName>71239877788</fromUserName>
            <amount>80</amount>
            <GUID>AL-2383-test-local-gera-06</GUID>
            <token>745108</token>
         </CashOutRequest>
      </ns:createCashOut>
   </soapenv:Body>
</soapenv:Envelope>
```
### 2.2 Пример ответа на снятие (createCashOut)
Положительный ответ содержит статус с техническим названием terminalPaymentTransactionStatus. Пример:

```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:createCashOutResponse xmlns:ns2="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
         <return>
            <header>
               <userMessage>Done</userMessage>
               <developerMessage>Ok</developerMessage>
               <status>0</status>
               <timestamp>2019-01-21T11:01:56.316+06:00</timestamp>
            </header>
            <terminalPaymentTransactionStatus>PENDING</terminalPaymentTransactionStatus>
         </return>
      </ns2:createCashOutResponse>
   </soap:Body>
</soap:Envelope>
```

Отрицательный ответ представляет собой стандартный soapFault. Пример:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <soap:Fault>
         <faultcode>soap:Client</faultcode>
         <faultstring>Token is illegal</faultstring>
         <detail>
            <developerMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">cy.com.netinfo.netteller.exception.credential.TokenNotFoundException</developerMessage>
            <userMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">Token is illegal</userMessage>
            <stackHash xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1"/>
         </detail>
      </soap:Fault>
   </soap:Body>
</soap:Envelope>
```
После статуса PENDING необходимо повторить запрос, не изменяя данные, пока не придет один из финальных статусов: COMPLETED или DECLINED. Транзакция идентифицируется по полям requester и GUID. Сочетание данных полей должно быть уникальным. Если происходит новый запрос, но requester и GUID уже существуют в системе, то в ответе вернется статус существующего платежа. 

Пример ответа на повторный запрос с успешно завершенным снятием:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:createCashOutResponse xmlns:ns2="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
         <return>
            <header>
               <userMessage>Done</userMessage>
               <developerMessage>Ok</developerMessage>
               <status>0</status>
               <timestamp>2019-01-21T11:12:08.776+06:00</timestamp>
            </header>
            <terminalPaymentTransactionStatus>COMPLETED</terminalPaymentTransactionStatus>
         </return>
      </ns2:createCashOutResponse>
   </soap:Body>
</soap:Envelope>
```

xsd можно найти [здесь](https://github.com/allpaykz/allpay-public/tree/develop/allpay-public-soap/allpay-public-soap-common/src/main/resources/xsds/v1_0)