/*
1. Выведите Ваш возраст на текущий день в секундах 
*/

SELECT DATEDIFF(CURDATE(), '1983-04-23') * 24 * 60 * 60 AS my_age_second;   

/*2. Выведите какая дата будет через 51 день
*/
SELECT DATE_ADD(CURDATE(), INTERVAL 51 DAY) AS past_date;

/*
. Отформатируйте предыдущей запрос - выведите день недели для этой даты Используйте документацию My SQL
*/
SELECT DAYNAME(DATE_ADD(CURDATE(), INTERVAL 51 DAY)) AS past_date;
/*
THURSDAY    Я применила функцию  DAYNAME -Возвращает название дня недели для date. Язык, используемый для названия, определяется значением lc_time_namesсистемной переменной (см. раздел 12.16 «Поддержка локали сервера MySQL» ). Возвращает значение, NULLесли dateравно NULL.*/ 


/*
4.  Подключитесь к базе данных northwind Выведите столбец с исходной датой создания транзакции transaction_created_date из таблицы inventory_transactions, 

а также столбец полученный прибавлением 3 часов к этой дате
*/

USE northwind;
SELECT 
    DATE_ADD(transaction_created_date,
        INTERVAL 3 HOUR) AS hours_date
FROM
    inventory_transactions;
    
    /*
     Выведите столбец с текстом  'Клиент с id <customer_id> сделал заказ <order_date>' из таблицы orders

Запрос написать двумя способами - с использованием неявных преобразований а также с указанием изменения типа данных для столбца customer_id

Внимание В MySQL функция CAST не принимает VARCHAR в качестве параметра для длины. Вместо этого, нужно использовать CHAR для указания длины. 


    */
    /* неявное преоброзование */
    SELECT  
    CONCAT('Клиент с id', customer_id, 'сделал заказ', order_date )
    AS order_info 
    FROM orders;
    /*явное преоброзование */
    
    SELECT CONCAT(
    'Клиент с id ',
    CAST(customer_id AS CHAR),
    ' сделал заказ ',
    CAST(order_date AS CHAR)
) AS order_info
FROM orders;
    
    

