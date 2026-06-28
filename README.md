# PostGIS and Leaflet Web Mapping Stack

Spatial database and web mapping projects showing how location data can move from database queries into browser-ready interactive maps.

## Project Index

| Project | Product-style focus | Stack |
| --- | --- | --- |
| [PostGIS spatial queries](projects/postgis-spatial-queries/) | Location-services query layer for proximity and containment analysis | PostgreSQL, PostGIS, SQL |
| [UW campus basic Leaflet map](projects/uw-campus-basic-map/) | Lightweight web map foundation | Leaflet, OpenStreetMap, JavaScript |
| [U.S. vector layers in Leaflet](projects/us-vector-layers/) | Client-side vector rendering for points, lines, and polygons | Leaflet, JavaScript |
| [UW comfort zones GeoJSON map](projects/uw-comfort-zones-geojson/) | Interactive polygon map with feature-level styling and hover behavior | Leaflet, GeoJSON |
| [Seattle student essentials map](projects/seattle-student-essentials-map/) | Product-style local discovery map for students and visitors | Leaflet, JavaScript, OpenStreetMap |

## Core Skills

- Writing spatial SQL with `ST_DWithin`, `ST_Contains`, `ST_Centroid`, `ST_Distance`, and `ST_AsText`.
- Joining business attributes to geometry tables through lookup tables.
- Translating spatial database outputs into QGIS layers and web map concepts.
- Building browser-based interactive maps with Leaflet and GeoJSON.
- Styling points, lines, and polygons for readable map interaction.
- Turning review notes into product requirements, interaction design, and a working prototype.

## Local Viewing

Each Leaflet project is a standalone HTML file. Open its `index.html` in a browser to view the map. The maps load Leaflet and OpenStreetMap tiles from public CDNs.

## Public-Safety Notes

This repo includes cleaned source files and project explanations. Large private packets are not published; the SQL and web map work is extracted into portfolio-ready files.
