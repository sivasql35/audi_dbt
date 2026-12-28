{% macro create_db_mco(dbname) %}

    {% set q %}
      create database if not exists {{dbname}}
    {% endset %}
    
    {% do run_query(q) %}
    
{% endmacro %}