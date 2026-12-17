-- macros/generate_database_name.sql
{% macro generate_database_name(custom_database_name=none, node=none) -%}
 
    {%- set default_database = target.database -%}
    {%- if custom_database_name is none -%}
 
        {{ default_database }}
 
    {%- elif env_var('DBT_ENVIRONMENT_NAME', 'dev') == 'prod' -%}
 
        {{ custom_database_name | trim }}
 
    {%- else -%}
 
        {{ default_database }}
 
    {%- endif -%}
 
{%- endmacro %}
