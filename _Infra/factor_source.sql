select
    'insert into dim_transaction_types(external_id, name) values (' +
    cast(transtypeid as varchar(max)) + ',' +
    case when description is null then 'null' else '''' + replace(description, '''', '''''') + '''' end + ');' as [sql]
from dbo.transtype
order by transtypeid;
go

with cte_sales as (
    select
        year(v.TicketDate) as [year],
        month(v.TicketDate) as [month],
        v.PaymentTypeID as payment_type_external_id,
        v.transtype as transaction_type_external_id,
        sum(v.amount) as amount,
        sum(isnull(j.discountamount, 0)) as discount_amount,
        case
            when v.PaymentTypeID = 216 then round(sum(v.amount) * case year(v.TicketDate)
                when 2021 then 0.02
                when 2022 then 0.022
                when 2023 then 0.021
                else 0
            end, 2)
            else 0
        end as bank_commission,
        count(distinct cast(v.TicketNumber as varchar(30)) + '|' + cast(v.DepartmentID as varchar(30))) as ticket_count
    from dbo.vw_SalesTicketInfo as v
    inner join dbo.Journal as j on j.transnumber = v.ID
    inner join dbo.transtype as tt on tt.transtypeid = v.transtype and tt.description = 'PLU Sales'
    where v.PreviewGroupType = 'POS' and v.[status] = 0
    group by year(v.TicketDate), month(v.TicketDate), v.PaymentTypeID, v.transtype
)
select
    'insert into fact_sales(company_id, period_id, payment_type_id, transaction_type_id, amount, discount_amount, bank_commission, ticket_count) ' +
    'select c.id, p.id, pt.id, tt.id, ' +
    convert(varchar(max), convert(numeric(38, 2), amount)) + ',' +
    convert(varchar(max), convert(numeric(38, 2), discount_amount)) + ',' +
    convert(varchar(max), convert(numeric(38, 2), bank_commission)) + ',' +
    cast(ticket_count as varchar(max)) +
    ' from dim_companies as c cross join dim_periods as p cross join dim_payment_types as pt cross join dim_transaction_types as tt' +
    ' where c.external_id = 6 and p."year" = ' + cast([year] as varchar(max)) +
    ' and p."month" = ' + cast([month] as varchar(max)) +
    ' and pt.external_id = ' + cast(payment_type_external_id as varchar(max)) +
    ' and tt.external_id = ' + cast(transaction_type_external_id as varchar(max)) + ';' as [sql]
from cte_sales
order by [year], [month], payment_type_external_id;
go