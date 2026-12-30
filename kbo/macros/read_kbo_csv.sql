{% macro read_kbo_csv(table_name) -%}
    {%- set root_path = var('kbo_files_root_path').rstrip('/') -%}
    {%- if root_path.lower().endswith('.zip') and not root_path.lower().startswith('zip://') -%}
        {%- set root_path = 'zip://' ~ root_path -%}
    {%- endif -%}
    read_csv('{{ root_path }}/{{ table_name }}.csv')
{%- endmacro %}
