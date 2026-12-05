do $$
begin
    -- создание таблицы фактов по продажам
    begin
        create sequence if not exists seq_fact_sales;
        drop table if exists fact_sales cascade;

        create table fact_sales (
            id bigint primary key default nextval('seq_fact_sales'),
            company_id bigint, -- код организации
            store_id bigint, -- код склада / зала
            product_id bigint not null, -- код номенклатуры (товар/блюдо)
            category_id bigint, -- код группы номенклатуры
            range_id bigint, -- код единицы измерения
            operation_name text, -- тип операции
            ticket_number text, -- номер чека
            ticket_date timestamp without time zone, -- дата и время чека
            quantity numeric(18, 4) not null default 0, -- количество
            price numeric(18, 2) not null default 0, -- цена за единицу
            total_amount numeric(18, 2) not null default 0, -- сумма продажи
            date_add timestamp without time zone not null default now(), -- дата вставки
            month_id int -- код временного отрезка (месяц)
        );

        comment on table fact_sales 
            is 'Таблица фактов - учет продаж и возвратов';

        comment on column fact_sales.id 
            is 'Уникальный номер записи продажи';

        comment on column fact_sales.company_id 
            is 'Код организации';

        comment on column fact_sales.store_id 
            is 'Код склада/зала';

        comment on column fact_sales.product_id 
            is 'Код номенклатур';

        comment on column fact_sales.category_id 
            is 'Код категории товара';

        comment on column fact_sales.range_id 
            is 'Код единицы измерения';

        comment on column fact_sales.operation_name 
            is 'Вид операции (Продажа / Возврат)';

        comment on column fact_sales.ticket_number 
            is 'Номер кассового чека';

        comment on column fact_sales.ticket_date 
            is 'Дата и время пробития чека';

        comment on column fact_sales.quantity 
            is 'Количество проданного товара';

        comment on column fact_sales.price 
            is 'Цена за единицу товара';

        comment on column fact_sales.total_amount 
            is 'Итоговая сумма продажи';

        comment on column fact_sales.date_add 
            is 'Дата и время вставки записи';

        comment on column fact_sales.month_id 
            is 'Код временного отрезка (месяц)';
    end;

    -- добавление связей
    begin
        alter table fact_sales 
            add foreign key (store_id) references dim_stores(id);

        alter table fact_sales 
            add foreign key (product_id) references dim_products(id);

        alter table fact_sales 
            add foreign key (category_id) references dim_categories(id);

        alter table fact_sales 
            add foreign key (range_id) references dim_ranges(id);

        alter table fact_sales 
            add foreign key (month_id) references dim_time_month(month_id);
    end;

    -- cоздание таблицы фактов по персоналу
    begin
        create sequence if not exists seq_fact_personnel;
        drop table if exists fact_personnel cascade;

        create table fact_personnel (
            id bigint primary key default nextval('seq_fact_personnel'),
            personnel_id bigint not null, -- код сотрудника
            job_id int, -- код должности
            job_title text, -- наименование должности
            start_date timestamp without time zone, -- дата и время начала смены
            stop_date timestamp without time zone, -- дата и время окончания смены
            work_hours numeric(18, 2) not null default 0, -- отработанные часы
            fact_work_hours numeric(18, 2), -- скорректированные часы по табелю
            date_add timestamp without time zone not null default now(), -- дата вставки
            month_id int -- код временного отрезка (месяц)
        );

        comment on table fact_personnel 
            is 'Таблица фактов - учет рабочего времени персонала';

        comment on column fact_personnel.id 
            is 'Уникальный номер записи смены';

        comment on column fact_personnel.personnel_id 
            is 'Код сотрудника';

        comment on column fact_personnel.job_id 
            is 'Код должности сотрудника';

        comment on column fact_personnel.job_title 
            is 'Наименование должности';

        comment on column fact_personnel.start_date 
            is 'Дата и время начала рабочей смены';

        comment on column fact_personnel.stop_date 
            is 'Дата и время окончания рабочей смены';

        comment on column fact_personnel.work_hours 
            is 'Количество отработанных часов за смену';

        comment on column fact_personnel.fact_work_hours 
            is 'Скорректированное вручную количество часов по табелю';

        comment on column fact_personnel.date_add 
            is 'Дата и время вставки записи';

        comment on column fact_personnel.month_id 
            is 'Код временного отрезка (месяц)';
    end;

    begin
        alter table fact_personnel 
            add foreign key (personnel_id) references dim_personnel(id);

        alter table fact_personnel 
            add foreign key (month_id) references dim_time_month(month_id);
    end;

    raise notice 'Таблицы фактов по продажам и персоналу успешно созданы!';
end $$;