{% macro log_dbt_run() %}
    insert into {{ target.database }}.{{ target.schema }}.dbt_audit_log
        (invocation_id, dbt_command, run_started_at)
    values (
        '{{ invocation_id }}',
        '{{ flags.WHICH }}',
        '{{ run_started_at.strftime("%Y-%m-%d %H:%M:%S") }}'
    )
{% endmacro %}