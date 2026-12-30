{% macro read_kbo_csv(table_name) -%}
    {%- set root_path = var('kbo_files_root_path').rstrip('/') -%}
    read_csv('{{ root_path }}/{{ table_name }}.csv')
{%- endmacro %}
