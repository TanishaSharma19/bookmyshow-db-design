-- List all shows on a given date at a given theatre

SELECT 
    m.movie_name,
    s.screen_name,
    st.show_date,
    st.show_time
FROM theatre t
JOIN screen s ON t.theatre_id = s.theatre_id
JOIN show_details sd ON s.screen_id = sd.screen_id
JOIN movie m ON sd.movie_id = m.movie_id
JOIN show_timing st ON sd.show_id = st.show_id
WHERE 
    t.theatre_name = 'PVR Cinemas'
    AND st.show_date = '2026-01-20'
ORDER BY st.show_time;
