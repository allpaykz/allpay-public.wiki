### Получение сохраненых карт пользователя allpay

Для получения данных по карточкам пользователя, необходимо сделать запрос в систему allpay. В ответ будут предоставлены маски карточек вида _444444-xx-xxxx-4444_ и их специальные id в системе epay. Система allpay не хранит напрямую данные по карточкам клиента.

Запрос делается на следующие url:
beta:http://beta.allpay.kz/mfs/webresources/integrationApiCardManagementService/getUserCards

prod:http://mfs.allpay.kz/mfs/webresources/integrationApiCardManagementService/getUserCards


