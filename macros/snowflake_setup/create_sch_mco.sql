{% macro create_sch_mco(schname) %}
    {% set q %}
        create schema if not exists {{schname}}
    {% endset %}
    
    {% do run_query(q) %}
{% endmacro %}