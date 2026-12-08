do $$
begin
    begin
        create sequence if not exists seq_dim_companies;
        create table if not exists dim_companies (
            id bigint primary key default nextval('seq_dim_companies'),
            external_id bigint not null,
            name text
        );
        insert into dim_companies(external_id, name)
        select 6, 'ИП Лукьянова Анастасия Игоревна'
        where not exists (select 1 from dim_companies where external_id = 6);
    end;

    begin
        create sequence if not exists seq_dim_periods;
        create table if not exists dim_periods (
            id bigint primary key default nextval('seq_dim_periods'),
            "year" integer not null,
            "month" integer not null,
            start_period timestamp not null,
            stop_period timestamp not null,
            "quarter" integer not null
        );
        insert into dim_periods("year", "month", start_period, stop_period, "quarter")
        select
            extract(year from d)::int,
            extract(month from d)::int,
            d::timestamp,
            (d + interval '1 month - 1 second')::timestamp,
            extract(quarter from d)::int
        from generate_series('2020-11-01'::date, '2024-01-01'::date, interval '1 month') as d;
    end;

    begin
        create sequence if not exists seq_dim_payment_types;
        create table if not exists dim_payment_types (
            id bigint primary key default nextval('seq_dim_payment_types'),
            external_id bigint not null,
            name text
        );
        insert into dim_payment_types(external_id, name) values (0, 'Не известно');
        insert into dim_payment_types(external_id, name) values (211, 'Наличные');
        insert into dim_payment_types(external_id, name) values (216, 'Безналичные');
        insert into dim_payment_types(external_id, name) values (218, 'Сдача');
    end;

    begin
        create sequence if not exists seq_dim_transaction_types;
        create table if not exists dim_transaction_types (
            id bigint primary key default nextval('seq_dim_transaction_types'),
            external_id bigint not null,
            name text
        );        insert into dim_transaction_types(external_id, name) values (14,'Rent');
        insert into dim_transaction_types(external_id, name) values (15,'Lottery');
        insert into dim_transaction_types(external_id, name) values (101,'PLU Sales');
        insert into dim_transaction_types(external_id, name) values (102,'Refund');
        insert into dim_transaction_types(external_id, name) values (103,'RA');
        insert into dim_transaction_types(external_id, name) values (104,'PO');
        insert into dim_transaction_types(external_id, name) values (105,'Singles');
        insert into dim_transaction_types(external_id, name) values (111,'Списание по себестоимости');
        insert into dim_transaction_types(external_id, name) values (112,'Выпуск готовой продукции');
        insert into dim_transaction_types(external_id, name) values (115,'Поступление ингредиентов');
        insert into dim_transaction_types(external_id, name) values (116,'Инвентаризация');
        insert into dim_transaction_types(external_id, name) values (117,'Прием и обработка заявок на производство');
        insert into dim_transaction_types(external_id, name) values (118,'Списание ингредиентов');
        insert into dim_transaction_types(external_id, name) values (130,null);
        insert into dim_transaction_types(external_id, name) values (131,null);
        insert into dim_transaction_types(external_id, name) values (150,null);
        insert into dim_transaction_types(external_id, name) values (151,null);
        insert into dim_transaction_types(external_id, name) values (201,'Payment');
        insert into dim_transaction_types(external_id, name) values (211,'Cash');
        insert into dim_transaction_types(external_id, name) values (212,'USD');
        insert into dim_transaction_types(external_id, name) values (213,'Master Card');
        insert into dim_transaction_types(external_id, name) values (214,'Client Card');
        insert into dim_transaction_types(external_id, name) values (215,'Debit');
        insert into dim_transaction_types(external_id, name) values (216,'Visa');
        insert into dim_transaction_types(external_id, name) values (217,'AExspress');
        insert into dim_transaction_types(external_id, name) values (218,'Change');
        insert into dim_transaction_types(external_id, name) values (221,'$5');
        insert into dim_transaction_types(external_id, name) values (222,'$10');
        insert into dim_transaction_types(external_id, name) values (223,'$20');
        insert into dim_transaction_types(external_id, name) values (224,'$50');
        insert into dim_transaction_types(external_id, name) values (225,'$100');
        insert into dim_transaction_types(external_id, name) values (301,'Login');
        insert into dim_transaction_types(external_id, name) values (302,'Receipt on/off');
        insert into dim_transaction_types(external_id, name) values (303,'Cancel');
        insert into dim_transaction_types(external_id, name) values (304,'Void');
        insert into dim_transaction_types(external_id, name) values (305,'The End of Day');
        insert into dim_transaction_types(external_id, name) values (306,'Exit');
        insert into dim_transaction_types(external_id, name) values (307,'Customer ID');
        insert into dim_transaction_types(external_id, name) values (308,'Search');
        insert into dim_transaction_types(external_id, name) values (309,'Clear');
        insert into dim_transaction_types(external_id, name) values (310,'Reports');
        insert into dim_transaction_types(external_id, name) values (311,'No Sale');
        insert into dim_transaction_types(external_id, name) values (312,'Receipt print');
        insert into dim_transaction_types(external_id, name) values (313,'.00');
        insert into dim_transaction_types(external_id, name) values (314,'.');
        insert into dim_transaction_types(external_id, name) values (315,'Receipt Not Active');
        insert into dim_transaction_types(external_id, name) values (320,'Digits');
        insert into dim_transaction_types(external_id, name) values (330,'<-');
        insert into dim_transaction_types(external_id, name) values (331,'->');
        insert into dim_transaction_types(external_id, name) values (332,'esc');
        insert into dim_transaction_types(external_id, name) values (333,'Backspace');
        insert into dim_transaction_types(external_id, name) values (334,'Delete');
        insert into dim_transaction_types(external_id, name) values (335,'Line Up');
        insert into dim_transaction_types(external_id, name) values (336,'Line Down');
        insert into dim_transaction_types(external_id, name) values (337,'Page Up');
        insert into dim_transaction_types(external_id, name) values (338,'Page Down');
        insert into dim_transaction_types(external_id, name) values (339,'Menu');
        insert into dim_transaction_types(external_id, name) values (341,'Letters');
        insert into dim_transaction_types(external_id, name) values (381,'Financial Report');
        insert into dim_transaction_types(external_id, name) values (382,'Category  Report');
        insert into dim_transaction_types(external_id, name) values (383,'Product   Report');
        insert into dim_transaction_types(external_id, name) values (384,'Hourly    Report');
        insert into dim_transaction_types(external_id, name) values (385,'Journal   Report');
        insert into dim_transaction_types(external_id, name) values (386,'Начало работы');
        insert into dim_transaction_types(external_id, name) values (387,'Окончание работы');
        insert into dim_transaction_types(external_id, name) values (401,'Quantity');
        insert into dim_transaction_types(external_id, name) values (402,'Hold/Recall');
        insert into dim_transaction_types(external_id, name) values (403,'New  Set of Transactions');
        insert into dim_transaction_types(external_id, name) values (404,'Help');
        insert into dim_transaction_types(external_id, name) values (405,'Setup Keyboard');
        insert into dim_transaction_types(external_id, name) values (406,'GST Shift');
        insert into dim_transaction_types(external_id, name) values (407,'PST Shift');
        insert into dim_transaction_types(external_id, name) values (408,'Change');
        insert into dim_transaction_types(external_id, name) values (409,'Price');
        insert into dim_transaction_types(external_id, name) values (410,'Discount');
        insert into dim_transaction_types(external_id, name) values (411,'Find Receipt');
        insert into dim_transaction_types(external_id, name) values (412,'Change Keyboard');
        insert into dim_transaction_types(external_id, name) values (501,'Total');
        insert into dim_transaction_types(external_id, name) values (716,'Внесение в кассу');
        insert into dim_transaction_types(external_id, name) values (717,'Выдача из кассы');
        insert into dim_transaction_types(external_id, name) values (723,'Завершение рабочего дня');
    end;

    begin
        create sequence if not exists seq_fact_sales;
        create table if not exists fact_sales (
            id bigint primary key default nextval('seq_fact_sales'),
            company_id bigint not null,
            period_id bigint not null,
            payment_type_id bigint not null,
            transaction_type_id bigint not null,
            amount numeric(18, 2) not null default 0,
            discount_amount numeric(18, 2) not null default 0,
            bank_commission numeric(18, 2) not null default 0,
            ticket_count integer not null default 0
        );
    end;

    begin
        alter table fact_sales add foreign key (company_id) references dim_companies(id);
        alter table fact_sales add foreign key (period_id) references dim_periods(id);
        alter table fact_sales add foreign key (payment_type_id) references dim_payment_types(id);
        alter table fact_sales add foreign key (transaction_type_id) references dim_transaction_types(id);
    end;

    begin        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 866707.75,20362.25,0.00,1038 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2020 and p.month = 11 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2020 and p.month = 12 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1400984.00,31849.00,0.00,1579 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2020 and p.month = 12 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1527536.75,32316.75,0.00,1734 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 1 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 2 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1375229.00,33949.00,0.00,1486 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 2 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 3 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1245648.95,28502.05,0.00,1405 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 3 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 4 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1061584.20,33130.30,0.00,1189 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 4 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 5 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1231227.55,48929.95,0.00,1351 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 5 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 6 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1061172.00,41923.00,0.00,1169 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 6 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 7 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1122141.75,46564.75,0.00,1225 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 7 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 8 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1087909.25,46117.25,0.00,1165 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 8 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 9 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1120625.50,41354.00,0.00,1150 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 9 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 10 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 993367.25,39267.25,0.00,1048 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 10 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 11 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1088322.00,36442.00,0.00,1147 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 11 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 12 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1157454.60,43046.15,0.00,1178 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2021 and p.month = 12 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 1 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1123495.75,44064.75,0.00,1159 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 1 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1014113.85,39720.15,0.00,1017 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 2 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 3 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1096772.00,47677.75,0.00,1068 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 3 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 4 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1109553.20,35701.30,0.00,1026 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 4 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 5 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1142401.65,45959.60,0.00,1078 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 5 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,9 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 6 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 972276.75,37470.75,0.00,951 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 6 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 7 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1080365.00,48978.00,0.00,1034 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 7 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 8 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 939973.75,36845.75,0.00,880 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 8 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 9 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1009795.75,43135.25,0.00,966 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 9 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 10 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1070966.00,46447.00,0.00,1010 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 10 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 11 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1281642.50,50907.50,0.00,1196 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 11 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 2200.00,0.00,48.40,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 11 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,8 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 12 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1714994.50,58325.50,0.00,1605 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 12 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1873.00,117.00,41.21,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2022 and p.month = 12 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 1 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1467228.00,56914.75,0.00,1383 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 1 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 3530.00,0.00,74.13,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 1 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 2 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1151863.50,48630.00,0.00,1069 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 2 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 4680.50,214.50,98.29,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 2 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 3 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1292973.00,50302.00,0.00,1164 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 3 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 2510.00,0.00,52.71,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 3 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,3 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 4 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1137781.15,60586.50,0.00,1110 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 4 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 5439.00,0.00,114.22,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 4 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 5 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1083180.50,52907.75,0.00,1067 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 5 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1350.00,0.00,28.35,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 5 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 6 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1040980.00,46300.75,0.00,1022 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 6 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 178.50,31.50,3.75,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 6 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,6 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 7 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 959744.60,58419.75,0.00,984 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 7 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,4 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 8 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 970270.46,75759.00,0.00,1025 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 8 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,2 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 9 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1015342.62,63529.00,0.00,999 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 9 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,5 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 10 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 1063963.59,68746.00,0.00,1004 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 10 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 2160.00,0.00,45.36,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 10 and pt.external_id = 216 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,7 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 11 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 978441.25,45973.75,0.00,884 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 11 and pt.external_id = 211 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 0.00,0.00,0.00,1 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 12 and pt.external_id = 0 and tt.external_id = 101;
        insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) select c.id, p.id, pt.id, tt.id, 216304.25,9003.25,0.00,189 from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt where c.external_id = 6 and p.year = 2023 and p.month = 12 and pt.external_id = 211 and tt.external_id = 101;
    end;
end $$;