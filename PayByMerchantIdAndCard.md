### Оплата Мерчанту с использованием банковской карты (редактируется)

![Оплата карточкой](http://www.plantuml.com/plantuml/svg/pLNDQXDH5DxFKnpgHY7n0Ln8mGOHj7RX2umuLMbijQOBTpEfjKY4W1itYlW6j-FSEgHcyWhdl97VFRbsRbDd224B5mcvX_FpVT_voURRGNmuE7hLZpRu1vUIoP0j_sP3_9Mjf7BAXgSmcflyMKQtDgXxb-9-_tNyZkwG--PVy9X9ofLaqVx18A73byzV3EXWzw_VZVZDKHpnDpR8Ll8K_bQ6A3Kc7_Y1BPuPISOLyXMk9i2C2MwfFboH2VnABgDa_ncvGf7FtmMaPT5xp1LikKFHePtUzjQ3xVjHAtO4ympOBf1jNACFg1Fdb22YGz7SKuvHtGBw5B6MF2d_-Aa8Aivb1Fy2tcC5fTaCe4suHCQhjEIuYTQb99v5FzbL4ikgubb-2UcWJGlzOFlFVf3opHqVIMjrEfUyGZcqhO4OSgAyLRhRDOsr3EDAuv4ipeT66Hc2G1OEo-eoVrSzFW4hP6EZONWlD7lKs6oUEJi-9qXG86H8d0DdE2dAOoKzaxcQUtjFMrPRlTR69-UfAw5CmZtHqI6U86UgutMAtxOpNx32joZbSur1ivp_XGTmNfDNhDrmL40kw77hwlj7FSHrgKKCrY-97sYz1TSNHZUTpzHyvi22QHwUn0ASvRq_bD3HYUCEnfL9PDEi-tMibPeSqey1ofRhkjPJqdW7bg7vFzo4rfDmx_6ZdOUz9xsjQ1DGyK_w1m00)

#### Предусловия
1. Мерчант зарегистрирован в системе Allpay
2. Мерчанту присвоена ИД  терминала в системе Allpay
3. Клиент-Плательщик(далее Плательщик) имеет банковскую карту с достаточным для оплаты суммой денежных средств. Плательщик выполнил вход в личный кабинет в интернет-портале Мерчанта

#### Основной бизнес сценарий
1. Клиент-плательщик нажимает на кнопку «Оплатить» и выбирает метод «Банковская карта», при этом в системе Мерчанта известна сумма платежа.
2. Система Мерчанта вызывает API Allpay и передает следующие параметры:
* № мобильного телефона плательщика
* Язык (необ., по дефолту будет ru)
* Сумма платежа
* ИД терминала Мерчанта 
* Назначение платежа
* Rrn транзакции
3. Allpay возвращает в Систему Мерчанта ответ, содержащий URL для вызова Epay и дополнительные параметры (postLink, backLink, failureBackLink). Система создает платеж со статусом «В обработке» и переадресует плательщика на страницу Epay. 
При этом в Epay передаются следующие данные:
* № терминала;
* № транзакции Allpay;
* Email плательщика;
* Сумма платежа;
* Success link (ссылку для переадресации плательщика при успешном выполнении платежа);
* Fail link (ссылку для переадресации плательщика при ошибке при выполнении платежа);
* Post link (ссылка по которой Epay вернет результат в Allpay).
4. Epay открывает страницу для заполнения данных банковской карты плательщика.
5. Плательщик указывает данные банковской карты с которой будут сниматься денежные средства: 
* ФИО владельца банковской карты
* Номер банковской карты
* Срок действия банковской карты – месяц/год
* CVV2/CVC2
* Email плательщика – заполнятся автоматически, если данные известны
* Контактный телефон плательщика (необязательное поле)
6. Плательщик нажимает на кнопку «Оплатить» на странице в Epay.
7. Epay проверяет данные и переадресует (открывает) плательщика на страницу подтверждения платежа 3D Secure или SMS кодом (в зависимости от банка, в котором выпущена карта плательщика) 
8. Плательщик вводит 3D Secure или получает SMS, вводит SMS, для подтверждения платежа и нажимает на кнопку «Далее». 
9. Epay проверяет 3D Secure или SMS код.
10. Epay отправляет ответ об успешном окончании транзакции оплаты в Allpay (Post link) и переадресует плательщика на страницу с сообщением об передаче платежа в обработку (Success link).
11. Allpay принимает ответ от Epay через Post link. 
12. Allpay отправляет запрос с rrn платежа в систему Мерчанта о том, что деньги в блоке. И ожидает ответ на дальнейшие действие. 
13. Система Мерчанта отвечает, что транзакцию можно завершать. 
14. Allpay переводит деньги с кошелька плательщика на кошелек Мерчанта 
15. Выполнение сценария завершается.

#### Техническая реализация API

Используется 3 типа API для вызова в пункте 2(Основной бизнес сценарий). Выбор зависит от 3 типов оплаты карточкой: MAIN(основной, когда пользователь вводит все данные по карточке), SAVED_CARD(используется сохраненная карточка), SAVED_CARD_NO3DSECURE(используется сохраненная карточка без 3D Secure).

1. [API с MAIN-методом для вызова в пункте 2(Основной бизнес сценарий)](https://github.com/allpaykz/allpay-public/wiki/PayByMerchantIdAndCard_Main_method)
2. [API с SAVED_CARD-методом для вызова в пункте 2(Основной бизнес сценарий)](https://github.com/allpaykz/allpay-public/wiki/PayByMerchantIdAndCard_SavedCard_method)
3. [API с SAVED_CARD_NO3DSECURE-методом для вызова в пункте 2(Основной бизнес сценарий)](https://github.com/allpaykz/allpay-public/wiki/PayByMerchantIdAndCard_SavedcardNo3DSecure_method)