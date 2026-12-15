-- macros/generate_schema_name.sql
{% macro generate_schema_name(custom_schema_name, node) -%}
 
    {%- set default_schema = target.schema -%}
    {%- if custom_schema_name is none -%}
 
        {{ default_schema }}
 
    {%- elif target.name == 'dev' -%}
 
        {{ custom_schema_name | trim }}
 
    {%- else -%}
 
        {{ default_schema }}_{{ custom_schema_name | trim }}
 
    {%- endif -%}
 
{%- endmacro %}
dbt run --select models/staging
dbt show --inline "select '{{ generate_schema_name('staging', none) | trim }}' as resolved_schema"
