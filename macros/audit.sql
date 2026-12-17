-- macros/audit.sql
{% macro create_audit_table() %}
    {% set sql %}
        create table if not exists {{ target.database }}.{{ target.schema }}.dbt_audit_log (
            invocation_id varchar,
            dbt_command varchar,
            run_started_at timestamp_ntz,
            logged_at timestamp_ltz default current_timestamp()
        )
    {% endset %}
    {% do run_query(sql) %}
    {% do log("Audit table ready in " ~ target.schema, info=True) %}
{% endmacro %}
 
 
{% macro log_dbt_run() %}
    insert into {{ target.database }}.{{ target.schema }}.dbt_audit_log
        (invocation_id, dbt_command, run_started_at)
    values (
        '{{ invocation_id }}',
        '{{ flags.WHICH }}',
        '{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}'
    )
    {% endmacro %}