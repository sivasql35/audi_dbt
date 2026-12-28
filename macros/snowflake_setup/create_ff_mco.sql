{% macro get_ddl_mco(ff_name, type) %}
    
    {% set q %}
        
        CREATE OR REPLACE FILE FORMAT {{ff_name}}
            TYPE = {{type}}
            PARSE_HEADER = TRUE
            FIELD_DELIMITER = ','
            FIELD_OPTIONALLY_ENCLOSED_BY = '"'
            TRIM_SPACE = TRUE
            NULL_IF = ('NULL', 'null', '')
            EMPTY_FIELD_AS_NULL = TRUE
            ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE
            MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

    {% endset %}

    {% do run_query(q) %}

{% endmacro %}