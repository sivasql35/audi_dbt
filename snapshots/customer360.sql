{% snapshot customer360 %}

    {{
        config(
            target_schema='dbt_snapshots',
            unique_key='CUSTOMER_ID',
            strategy='check',
            check_cols= 'all',
            invalidate_hard_deletes=True,
            snapshot_meta_column_names = {
                'dbt_scd_id': 'DBT_ID',
                'dbt_updated_at': 'UPDATED_AT',
                'dbt_valid_from' : 'EFFECTIVE_FROM',
                'dbt_valid_to' : 'EFFECTIVE_TO'
            }
        )
    }}

    select * from {{ ref('dim_customers') }}

 {% endsnapshot %}