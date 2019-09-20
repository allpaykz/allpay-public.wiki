### Описание взаимодействия для оплаты через терминалы - снятие

Адрес на [бете](http://mfs.beta.allpay.kz/allpay-public-soap/CashOutTransactionManagementService?wsdl) и [боевая](http://mfs.allpay.kz/allpay-public-soap/CashOutTransactionManagementService?wsdl)

#### 1.1 Пример запроса на проверку возможности проведения транзакции (checkCashOutThroughPayRequest)

Для проверки, Терминал отправляет запрос проверки транзакции, содержащий следующую информацию:

- номер телефона клиента (техническое имя поля: fromUserName);
- сумма (техническое имя поля: amount).

Пример запроса:
```
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
   <soapenv:Header/>
   <soapenv:Body>
      <ns:checkCashOutThroughPayRequest>
         <!--Optional:-->
         <CashOutThroughPayCheckRequest>
            <header>
               <!--Optional:-->
               <lang>?</lang>
               <timestamp>?</timestamp>
               <requester>?</requester>
            </header>
            <fromUserName>?</fromUserName>
            <amount>?</amount>
         </CashOutThroughPayCheckRequest>
      </ns:checkCashOutThroughPayRequest>
   </soapenv:Body>
</soapenv:Envelope>
```
#### 1.2 Пример ответа на проверку возможности проведения транзакции (checkCashOutThroughPayRequest)

Положительный ответ содержит статус равный 0. Пример:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:checkCashOutThroughPayRequestResponse xmlns:ns2="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
         <return>
            <header>
               <userMessage>Done</userMessage>
               <developerMessage>Ok</developerMessage>
               <status>0</status>
               <timestamp>2018-09-14T13:18:16.573+06:00</timestamp>
            </header>
         </return>
      </ns2:checkCashOutThroughPayRequestResponse>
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

#### 2.1 Пример запроса на снятие (createCashOutThroughPayment)

Для снятие, Терминал отправляет запрос, содержащий следующую информацию:

- номер телефона клиента (техническое имя поля: fromUserName);
- сумма (техническое имя поля: amount).
- RRN (техническое имя поля: GUID)
- дата платежа (техническое имя поля: paymentDate). По этой дате будет происходить сверка.

Пример:
```
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
   <soapenv:Header/>
   <soapenv:Body>
      <ns:createCashOutThroughPayment>
         <!--Optional:-->
         <CashOutThroughPayRequest>
            <header>
               <!--Optional:-->
               <lang>ru</lang>
               <timestamp>2018-08-09T11:20:22.414+06:00</timestamp>
               <requester>81306469</requester>
            </header>
            <fromUserName>996333444222</fromUserName>
            <amount>100</amount>
            <GUID>12332177678</GUID>
            <paymentDate>2018-08-09T11:20:22.414+06:00</paymentDate>
         </CashOutThroughPayRequest>
      </ns:createCashOutThroughPayment>
   </soapenv:Body>
</soapenv:Envelope>
```

#### 2.2 Пример ответа на снятие (createCashOutThroughPayment)

Положительный ответ содержит статус с техническим названием terminalPaymentTransactionStatus. Пример:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <ns2:createCashOutThroughPaymentResponse xmlns:ns2="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">
         <return>
            <header>
               <userMessage>Done</userMessage>
               <developerMessage>Ok</developerMessage>
               <status>0</status>
               <timestamp>2018-09-14T13:28:03.701+06:00</timestamp>
            </header>
            <terminalPaymentTransactionStatus>PENDING</terminalPaymentTransactionStatus>
         </return>
      </ns2:createCashOutThroughPaymentResponse>
   </soap:Body>
</soap:Envelope>
```

Отрицательный ответ представляет собой стандартный soapFault. Пример:
```
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
   <soap:Body>
      <soap:Fault>
         <faultcode>soap:Client</faultcode>
         <faultstring>Full phone number is not valid!</faultstring>
         <detail>
            <developerMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">cy.com.netinfo.netteller.exception.credential.InvalidLoginNameException</developerMessage>
            <userMessage xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1">Full phone number is not valid!</userMessage>
            <stackHash xmlns="http://www.allpay.kz/mfs/soap/CashOutTransactionManagement/1.1"/>
         </detail>
      </soap:Fault>
   </soap:Body>
</soap:Envelope>
```

xsd можно найти [здесь](https://github.com/allpaykz/allpay-public/tree/develop/allpay-public-soap/allpay-public-soap-common/src/main/resources/xsds/v1_0)