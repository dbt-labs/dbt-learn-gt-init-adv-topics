import holidays
 
 
def model(dbt, session):
    # Python models use dbt.config() for configuration.
    # Python models must be materialized as table or incremental,
    # and every third-party library must be listed in packages
    dbt.config(
        materialized="table",
        packages=["pandas", "holidays"]
    )
 
    # dbt.ref() references an upstream model and creates the DAG edge.
    df = dbt.ref("date_spine").to_pandas()
 
    country_holidays = holidays.country_holidays("US")
 
    # Snowflake returns unquoted column names in upper case
    df["IS_HOLIDAY"] = df["DATE_DAY"].apply(lambda d: d in country_holidays)
 
    # A Python model always returns a single DataFrame
    return df