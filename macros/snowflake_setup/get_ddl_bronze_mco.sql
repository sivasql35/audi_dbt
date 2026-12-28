{% macro get_ddl_bronze_mco(table_name, file_name) %}
    
    {% set q %}
        
        SELECT
            'CREATE TABLE {{table_name}} (' ||
            LISTAGG(
                '"' || COLUMN_NAME || '" ' || TYPE,
                ', '
            ) WITHIN GROUP (ORDER BY ORDER_ID)
            || ');' AS CREATE_TABLE_SQL
        FROM TABLE(
            INFER_SCHEMA(
                LOCATION => '@AUDI_DB.BRONZE.EXT_STG/{{file_name}}.csv',
                FILE_FORMAT => 'AUDI_DB.BRONZE.AUDI_CSV_FORMAT'
            )
        );

    {% endset %}

    {% do run_query(q) %}

{% endmacro %}