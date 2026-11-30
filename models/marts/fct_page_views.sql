{{ config(
    materialized = 'incremental',
    incremental_strategy = 'merge',
    unique_key = 'page_view_id',
    on_schema_change = 'append_new_columns',
    tags = ['nightly']
) }}

with events as (
    select * from {{ ref('stg_snowplow__events') }}
    {% if is_incremental() %}
    where collector_tstamp >= (
        select dateadd('day', -3, max(max_collector_tstamp))
        from {{ this }}
    )
    {% endif %}
),

page_views as (
    select * from events
    where event = 'page_view'
),

aggregated_page_events as (
    select
        page_view_id,
        count(*) * 10 as approx_time_on_page,
        min(derived_tstamp) as page_view_start,
        max(collector_tstamp) as max_collector_tstamp
    from events
    group by 1
),

joined as (
    select
        page_views.*,
        aggregated_page_events.approx_time_on_page,
        aggregated_page_events.page_view_start,
        aggregated_page_events.max_collector_tstamp,
        aggregated_page_events.page_view_start::date as page_view_date
    from page_views
    left join aggregated_page_events using (page_view_id)
)

select * from joined
