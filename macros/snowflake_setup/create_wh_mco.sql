{% macro create_wh_mco(whname) %}

    {% set q %}
      create warehouse if not exists {{whname}}  
    {% endset %}
    
    {% do run_query(q) %}

{% endmacro %}