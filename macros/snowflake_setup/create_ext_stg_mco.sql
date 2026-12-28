{% macro create_ext_stg_mco(stg_name, intg_name, url) %}

    {% set q %}

    CREATE OR REPLACE STAGE AUDI_DB.BRONZE.{{stg_name}}
    URL = '{{url}}'
    STORAGE_INTEGRATION = {{intg_name}}
    FILE_FORMAT = (
        TYPE = CSV
        SKIP_HEADER = 1
        FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    );
    {% endset %}
    
    {% do run_query(q) %}
    

{% endmacro %}