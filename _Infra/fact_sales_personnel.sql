do $$
begin
    begin
    -- создание таблицы фактов по продажам
        create sequence if not exists seq_fact_sales;

        create table if not exists fact_sales (
            id bigint primary key default nextval('seq_fact_sales'),
            month_id int not null, -- код временного отрезка (месяц)
            company_id bigint, -- код организации
            store_id bigint, -- код склада / зала
            product_id bigint not null, -- код номенклатуры (товара)
            category_id bigint, -- код группы номенклатуры
            range_id bigint, -- код единицы измерения
            personnel_id bigint, -- код сотрудника
            operation_type_id int, -- код вида операции (Продажа / Возврат)
            quantity numeric(18, 4) not null default 0, -- количество
            total_amount numeric(18, 2) not null default 0 -- сумма продажи
        );

        comment on table fact_sales is 'Таблица фактов: помесячный учет продаж и возвратов';
        comment on column fact_sales.id is 'Первичный ключ записи продажи';
        comment on column fact_sales.month_id is 'Код временного отрезка (месяц)';
        comment on column fact_sales.company_id is 'Код организации';
        comment on column fact_sales.store_id is 'Код склада или зала';
        comment on column fact_sales.product_id is 'Код номенклатуры (товара)';
        comment on column fact_sales.category_id is 'Код группы номенклатуры';
        comment on column fact_sales.range_id is 'Код единицы измерения';
        comment on column fact_sales.personnel_id is 'Код сотрудника';
        comment on column fact_sales.operation_type_id is 'Код вида операции';
        comment on column fact_sales.quantity is 'Количество проданного товара';
        comment on column fact_sales.total_amount is 'Сумма продажи';
    end;

    -- связи для fact_sales
    begin
        alter table fact_sales add foreign key (month_id) references dim_time_month(month_id);
        alter table fact_sales add foreign key (store_id) references dim_stores(id);
        alter table fact_sales add foreign key (product_id) references dim_products(id);
        alter table fact_sales add foreign key (category_id) references dim_categories(id);
        alter table fact_sales add foreign key (range_id) references dim_ranges(id);
        alter table fact_sales add foreign key (personnel_id) references dim_personnel(id);
        alter table fact_sales add foreign key (operation_type_id) references dim_operation_types(id);
    end;

    begin
    -- создание таблицы фактов по персоналу
        create sequence if not exists seq_fact_personnel;

        create table if not exists fact_personnel (
            id bigint primary key default nextval('seq_fact_personnel'),
            month_id int not null, -- код временного отрезка (месяц)
            personnel_id bigint not null, -- код сотрудника
            job_id int, -- код должности
            shifts_count int not null default 0, -- количество закрытых смен
            work_hours numeric(18, 2) not null default 0 -- отработанные часы 
        );

        comment on table fact_personnel is 'Таблица фактов: помесячный учет смен и рабочего времени персонала';
        comment on column fact_personnel.id is 'Первичный ключ записи';
        comment on column fact_personnel.month_id is 'Код временного отрезка (месяц)';
        comment on column fact_personnel.personnel_id is 'Код сотрудника';
        comment on column fact_personnel.job_id is 'Код должности сотрудника';
        comment on column fact_personnel.shifts_count is 'Количество закрытых смен сотрудника за период';
        comment on column fact_personnel.work_hours is 'Суммарное количество отработанных часов';
    end;

    -- связи для fact_personnel
    begin
        alter table fact_personnel add foreign key (month_id) references dim_time_month(month_id);
        alter table fact_personnel add foreign key (personnel_id) references dim_personnel(id);
    end;

    raise notice 'Таблицы fact_sales и fact_personnel успешно созданы!';
end $$;