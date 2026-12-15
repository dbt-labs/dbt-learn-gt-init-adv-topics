-- tests/generic/date_greater_than.sql
{% test date_greater_than(model, column_name, date_field) %}
 
select *
from {{ dim_customers }}
where {{ column_name }} < '{{ date_field }}'
 
{% endtest %}