do $$
begin
    begin
        create sequence if not exists seq_fact_purchases;
        drop table if exists fact_purchases cascade;

        create table fact_purchases (
            id bigint primary key default nextval('seq_fact_purchases'),
            product_id bigint not null, -- код номенклатуры (товара)
            range_id bigint, -- код ед. измерения
            category_id bigint, -- код группы номенклатуры
            vendor_id bigint, -- код поставщика
            quantity numeric(18, 4) not null default 0, -- количество
            total_amount numeric(18, 2) not null default 0, -- сумма
            date_add timestamp without time zone not null default now(), -- дата заполнения
            month_id int -- код веременного отрезка (месяц)
        );

        comment on table fact_purchases 
            is 'Таблица фактов';

        comment on column fact_purchases.id 
            is '1. Первичный ключ записи покупки';

        comment on column fact_purchases.product_id 
            is '2. Код номенклатуры (товара)';

        comment on column fact_purchases.range_id 
            is '3. Код единицы измерения';

        comment on column fact_purchases.category_id 
            is '4. Код группы номенклатуры';

        comment on column fact_purchases.vendor_id 
            is '5. Код поставщика';

        comment on column fact_purchases.quantity 
            is '6. Физическое количество закупленного товара';

        comment on column fact_purchases.total_amount 
            is '7. Сумма закупки';

        comment on column fact_purchases.date_add 
            is '8. Дата и время регистрации записи';

        comment on column fact_purchases.month_id 
            is '9. Код временного отрезка (месяц)';
    end;

    -- связи
    begin
        alter table fact_purchases 
            add foreign key (product_id) references dim_products(id);

        alter table fact_purchases 
            add foreign key (range_id) references dim_ranges(id);

        alter table fact_purchases 
            add foreign key (category_id) references dim_categories(id);

        alter table fact_purchases 
            add foreign key (vendor_id) references dim_vendors(id);

        alter table fact_purchases 
            add foreign key (month_id) references dim_time_month(month_id);
    end;

    raise notice 'Таблица fact_purchases успешно создана!';
end $$;