# PostGIS Spatial Query Layer

This project shows a spatial database workflow using franchise restaurant point data, lookup tables, King County polygon geometry, and an I-5 line layer. It is framed as a location-services query layer for proximity, containment, centroid, and distance analysis.

## Methods

- Counted records and summarized franchise totals with relational SQL.
- Joined restaurant points to franchise names through a lookup table.
- Used `ST_DWithin` to count restaurants within 1 mile and 2 miles of I-5.
- Used `ST_Centroid` and `ST_AsText` to derive a King County center point.
- Used `ST_Contains` to find franchise points inside King County.
- Used `ST_Distance` to rank restaurants by distance to a county centroid.
- Loaded query outputs into QGIS for map inspection and layer validation.

## Results Captured

- The national restaurant table contained 50,002 franchise restaurant records.
- McDonald's, Burger King, Pizza Hut, Taco Bell, and Wendy's were the largest franchise groups in the dataset.
- The one-mile I-5 query found McDonald's with the highest nearby count, followed by Jack in the Box.
- King County contained Burger King, Jack in the Box, Kentucky Fried Chicken, McDonald's, Pizza Hut, Taco Bell, and Wendy's records.
- A newer filtered table contained 10 fast-food records within 2 miles of I-5.

## Files

- [SQL query set](sql/fastfood_spatial_queries.sql)
