API на доступ к системе агентам и мерчантам предоставляется через SOAP. 
Для безопасного обмена сообщениями все XML подписываются обеими сторонами. Подпись реализована по стандарту W3C описанными в XSD схеме [XmlDSig](https://www.w3.org/TR/xmldsig-core/).
Все запросы и ответы подписываются и валидируются.

### Использования API на джава

Пример АПИ, который можно использовать, можно найти здесь: [создания клиента](https://github.com/allpaykz/allpay-public/blob/develop/allpay-public-soap/allpay-public-soap-demo/src/main/java/kz/allpay/soap/demo/CashInServlet.java#L77) и [вызов](https://github.com/allpaykz/allpay-public/blob/develop/allpay-public-soap/allpay-public-soap-demo/src/main/java/kz/allpay/soap/demo/CashInServlet.java#L96)
Сама логика добавления метаинформации и подписи находится [здесь](https://github.com/allpaykz/allpay-public/blob/develop/allpay-public-soap/allpay-public-soap-common/src/main/java/kz/allpay/mfs/ws/soap/handlers/SecuritySoapHandlerClient.java)
