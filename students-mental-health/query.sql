-- Аналіз впливу тривалості перебування (stay) на середні показники депресії (PHQ-9),
-- соціальної адаптації (SCS) та стресу акультурації (ASISS) серед іноземних студентів.

SELECT stay,
       COUNT(inter_dom) AS count_int,         -- кількість іноземних студентів у кожній групі
       ROUND(AVG(todep), 2) AS average_phq,   -- середній бал депресії (PHQ-9)
       ROUND(AVG(tosc), 2) AS average_scs,    -- середній бал соціальної адаптації (SCS)
       ROUND(AVG(toas), 2) AS average_as      -- середній бал стресу акультурації (ASISS)
FROM students
WHERE inter_dom = 'Inter'                     -- залишаємо лише іноземних студентів
GROUP BY stay
ORDER BY stay DESC;                           -- сортуємо за тривалістю перебування від більшої до меншої
