-- PostGIS spatial query examples using franchise restaurant points,
-- franchise lookup values, King County geometry, and an I-5 line layer.

-- Total franchise restaurant records.
SELECT COUNT(*) AS total_franchise_restaurants
FROM public.fastfoods;

-- Franchise totals ordered from largest to smallest.
SELECT
    l.franchise_name,
    COUNT(*) AS total_number
FROM public.fastfoods AS f
JOIN public.lu_franchises AS l
    ON f.franchise = l.franchise_code
GROUP BY l.franchise_name
ORDER BY total_number DESC;

-- Franchise counts within 1 mile of I-5.
SELECT
    fr.franchise_name,
    COUNT(DISTINCT ff.ff_id) AS restaurants_within_1_mile
FROM public.fastfoods AS ff
JOIN public.lu_franchises AS fr
    ON ff.franchise = fr.franchise_code
JOIN public.i5seattle_p AS i5
    ON ST_DWithin(ff.geom, i5.geom, 1609 * 1)
GROUP BY fr.franchise_name
ORDER BY restaurants_within_1_mile DESC;

-- King County centroid as WKT.
SELECT
    "COUNTY",
    ST_AsText(ST_Centroid(geom)) AS centroid
FROM public.kingcounty;

-- Unique franchise names within King County.
SELECT DISTINCT
    fr.franchise_name
FROM public.lu_franchises AS fr
JOIN public.fastfoods AS ff
    ON ff.franchise = fr.franchise_code
JOIN public.kingcounty AS kc
    ON ST_Contains(kc.geom, ff.geom)
ORDER BY fr.franchise_name;

-- Three closest franchise restaurants to the King County centroid.
SELECT
    fr.franchise_name,
    ff.ff_id,
    ROUND(ST_Distance(ff.geom, ST_Centroid(kc.geom))::numeric, 2) AS distance_meters
FROM public.lu_franchises AS fr
JOIN public.fastfoods AS ff
    ON ff.franchise = fr.franchise_code
CROSS JOIN public.kingcounty AS kc
WHERE ST_Contains(kc.geom, ff.geom)
ORDER BY distance_meters ASC
LIMIT 3;

-- Count newer fast-food records within 2 miles of I-5.
SELECT
    COUNT(DISTINCT f.ff_id) AS fastfoods_within_2_miles_of_i5
FROM public.fastfoods_recent AS f
JOIN public.i5seattle_p AS i5
    ON ST_DWithin(f.geom, i5.geom, 1609 * 2);

-- Closest newer fast-food record to the King County centroid.
WITH king_center AS (
    SELECT ST_Centroid(geom) AS geom
    FROM public.kingcounty
)
SELECT
    f.ff_id,
    l.franchise_name,
    f.restaurant_name,
    f.address,
    f.city,
    ROUND(ST_Distance(f.geom, k.geom)::numeric, 2) AS distance_meters
FROM public.fastfoods_recent AS f
JOIN public.lu_franchises AS l
    ON f.franchise = l.franchise_code
CROSS JOIN king_center AS k
ORDER BY distance_meters ASC
LIMIT 1;
