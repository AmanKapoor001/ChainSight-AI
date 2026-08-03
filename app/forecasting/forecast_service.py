from app.database.db_operations import fetch_all, fetch_one


# ============================================================
# FORECAST SUMMARY
# ============================================================

def get_forecast_summary():
    """
    Get overall demand forecasting statistics.
    """

    query = """
        SELECT
            COUNT(*) AS total_forecasts,

            COUNT(
                actual_quantity
            ) AS forecasts_with_actuals,

            ROUND(
                AVG(confidence_score),
                2
            ) AS average_confidence,

            ROUND(
                AVG(
                    ABS(
                        forecast_quantity - actual_quantity
                    )
                ),
                2
            ) AS mean_absolute_error

        FROM demand_forecasts
        WHERE actual_quantity IS NOT NULL;
    """

    return fetch_one(query)


# ============================================================
# ALL FORECASTS
# ============================================================

def get_all_forecasts():
    """
    Get all demand forecasts with product and warehouse details.
    """

    query = """
        SELECT
            df.forecast_id,
            p.sku,
            p.product_name,
            w.warehouse_name,
            df.forecast_date,
            df.forecast_quantity,
            df.actual_quantity,
            df.model_name,
            df.confidence_score,

            CASE
                WHEN df.actual_quantity IS NOT NULL
                THEN (
                    df.actual_quantity
                    - df.forecast_quantity
                )
                ELSE NULL
            END AS forecast_error

        FROM demand_forecasts df

        JOIN products p
            ON df.product_id = p.product_id

        JOIN warehouses w
            ON df.warehouse_id = w.warehouse_id

        ORDER BY df.forecast_date DESC;
    """

    return fetch_all(query)


# ============================================================
# PRODUCT FORECAST ACCURACY
# ============================================================

def get_forecast_accuracy_by_product():
    """
    Calculate Mean Absolute Error for each product.
    """

    query = """
        SELECT
            p.sku,
            p.product_name,

            COUNT(df.forecast_id)
                AS forecast_count,

            ROUND(
                AVG(
                    ABS(
                        df.forecast_quantity
                        - df.actual_quantity
                    )
                ),
                2
            ) AS mean_absolute_error,

            ROUND(
                AVG(df.confidence_score),
                2
            ) AS average_confidence

        FROM demand_forecasts df

        JOIN products p
            ON df.product_id = p.product_id

        WHERE df.actual_quantity IS NOT NULL

        GROUP BY
            p.product_id,
            p.sku,
            p.product_name

        ORDER BY mean_absolute_error ASC;
    """

    return fetch_all(query)


# ============================================================
# FORECAST ERROR ANALYSIS
# ============================================================

def get_forecast_errors():
    """
    Show actual demand versus forecasted demand.
    """

    query = """
        SELECT
            p.sku,
            p.product_name,
            w.warehouse_name,
            df.forecast_date,
            df.forecast_quantity,
            df.actual_quantity,

            (
                df.actual_quantity
                - df.forecast_quantity
            ) AS forecast_error,

            CASE
                WHEN df.actual_quantity >
                     df.forecast_quantity
                    THEN 'UNDER_FORECAST'

                WHEN df.actual_quantity <
                     df.forecast_quantity
                    THEN 'OVER_FORECAST'

                ELSE 'ACCURATE'
            END AS forecast_status

        FROM demand_forecasts df

        JOIN products p
            ON df.product_id = p.product_id

        JOIN warehouses w
            ON df.warehouse_id = w.warehouse_id

        WHERE df.actual_quantity IS NOT NULL

        ORDER BY df.forecast_date DESC;
    """

    return fetch_all(query)


# ============================================================
# MAIN TEST
# ============================================================

if __name__ == "__main__":

    print("\n📈 DEMAND FORECAST SUMMARY")
    print("-" * 50)

    summary = get_forecast_summary()

    if summary:
        print(
            f"Total forecasts: "
            f"{summary['total_forecasts']}"
        )

        print(
            f"Forecasts with actuals: "
            f"{summary['forecasts_with_actuals']}"
        )

        print(
            f"Average confidence: "
            f"{summary['average_confidence']}"
        )

        print(
            f"Mean Absolute Error: "
            f"{summary['mean_absolute_error']}"
        )

    print("\n📊 FORECAST ACCURACY BY PRODUCT")
    print("-" * 50)

    accuracy = get_forecast_accuracy_by_product()

    for row in accuracy:
        print(
            f"{row['sku']} | "
            f"{row['product_name']} | "
            f"MAE: {row['mean_absolute_error']} | "
            f"Confidence: {row['average_confidence']}"
        )

    print("\n📅 FORECAST DETAILS")
    print("-" * 50)

    forecasts = get_all_forecasts()

    for row in forecasts:
        print(
            f"{row['sku']} | "
            f"{row['product_name']} | "
            f"{row['warehouse_name']} | "
            f"Date: {row['forecast_date']} | "
            f"Forecast: {row['forecast_quantity']} | "
            f"Actual: {row['actual_quantity']} | "
            f"Model: {row['model_name']} | "
            f"Confidence: {row['confidence_score']}"
        )

    print("\n⚠️ FORECAST ERROR ANALYSIS")
    print("-" * 50)

    errors = get_forecast_errors()

    for row in errors:
        print(
            f"{row['sku']} | "
            f"{row['product_name']} | "
            f"Forecast: {row['forecast_quantity']} | "
            f"Actual: {row['actual_quantity']} | "
            f"Error: {row['forecast_error']} | "
            f"{row['forecast_status']}"
        )