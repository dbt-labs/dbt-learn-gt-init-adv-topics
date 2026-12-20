{% test date_greater(model, column_name, date_field) %}

select * from {{ model }}
where {{ column_name }} > '{{ date_field }}'

{% endtest %}