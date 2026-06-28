# PostGIS and Leaflet Web Mapping Portfolio

Public-facing spatial database and web mapping work focused on PostgreSQL/PostGIS, spatial SQL, QGIS-to-database workflows, GeoJSON, and Leaflet.

## Project Index

| Project | Tools | What it shows |
| --- | --- | --- |
| [PostGIS spatial queries](projects/postgis-spatial-queries/) | PostgreSQL, PostGIS, SQL, QGIS | Spatial predicates, distance analysis, centroids, buffers, and table joins |
| [UW campus basic Leaflet map](projects/uw-campus-basic-map/) | Leaflet, OpenStreetMap tiles, JavaScript | Basemap initialization, map center/zoom control, attribution |
| [U.S. vector layers in Leaflet](projects/us-vector-layers/) | Leaflet, JavaScript, markers, polylines, polygons | Vector styling, popups, dashed lines, hover-friendly markers |
| [UW comfort zones GeoJSON map](projects/uw-comfort-zones-geojson/) | Leaflet, GeoJSON, interactive polygons | FeatureCollection data, conditional styling, hover interactions, popups |

## Core Skills

- Writing spatial SQL with `ST_DWithin`, `ST_Contains`, `ST_Centroid`, `ST_Distance`, and `ST_AsText`.
- Joining business attributes to geometry tables through lookup tables.
- Translating spatial database outputs into QGIS layers and web map concepts.
- Building browser-based interactive maps with Leaflet and GeoJSON.
- Styling points, lines, and polygons for readable map interaction.

## Local Viewing

Each Leaflet project is a standalone HTML file. Open its `index.html` in a browser to view the map. The maps load Leaflet and OpenStreetMap tiles from public CDNs.

## Public-Safety Notes

This repo includes cleaned source files and project explanations. Full PDF packets with prompt-style structure were not published; the SQL and web map work was extracted into portfolio-ready files.
