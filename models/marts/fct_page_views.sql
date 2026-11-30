{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='event_id',
    on_schema_change='append_new_columns',
    tags=['nightly']
) }}

with all_events as (
    select * from {{ ref('stg_snowplow__events') }}
),
{% if is_incremental() %}
watermark as (
    select dateadd('day', -3, coalesce(
        max(max_collector_tstamp), max(collector_tstamp), '1900-01-01'::timestamp_ntz
    )) as window_start
    from {{ this }}
),
recent_page_views as (
    select distinct page_view_id
    from all_events
    where collector_tstamp >= (select window_start from watermark)
      and page_view_id is not null
),
{% endif %}
events as (
    select * from all_events
    {% if is_incremental() %}
    -- Recompute complete histories for IDs with newly collected events.
    where page_view_id in (select page_view_id from recent_page_views)
       or (page_view_id is null
           and collector_tstamp >= (select window_start from watermark))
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
    select *
    from page_views
    left join aggregated_page_events using (page_view_id)
)
select
    *,
    cast(page_view_start as date) as page_view_date
from joined
