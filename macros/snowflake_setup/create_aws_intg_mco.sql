{% macro create_aws_intg_mco(intg_name, aws_role_arn, url) %}

    {% set q %}

    CREATE OR REPLACE STORAGE INTEGRATION {{intg_name}}
    TYPE = EXTERNAL_STAGE
    STORAGE_PROVIDER = 'S3'
    ENABLED = TRUE
    STORAGE_AWS_ROLE_ARN =
        '{{aws_role_arn}}'
    STORAGE_ALLOWED_LOCATIONS =
        '{{url}}';    
        
    {% endset %}
    
    {% do run_query(q) %}
    

{% endmacro %}