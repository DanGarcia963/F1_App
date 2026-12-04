# IndyCar 2026 en F1_App

Ejecuta [INDYCAR_2026.sql](INDYCAR_2026.sql) en el editor SQL del proyecto Supabase de F1_App con su esquema PostgreSQL base. La transacción registra IndyCar, su calendario 2026, los participantes, las reglas y los resultados. Repetirla actualiza los resultados importados. El ID devuelto identifica la categoría en el selector y en la API.

| Dato verificado | Total |
| --- | ---: |
| Carreras | 18 |
| Trazados | 17 |
| Pilotos | 33 |
| Equipos según el nombre publicado en carrera | 14 |
| Resultados | 458 |

- [Calendario oficial](https://www.indycar.com/schedule?year=2026) y [resultados](https://www.indycar.com/Results). La fuente de cada carrera queda registrada mediante el ID de su sesión oficial. Milwaukee tiene dos carreras en la misma fecha y un trazado común. Las dos configuraciones de Indianápolis tienen circuitos distintos.
- [Clasificación de pilotos](https://www.indycar.com/standings/2026). La carga comprueba que la suma de cada piloto coincide con su total oficial. La API usa la posición oficial, incluidos los desempates.
- [Reglamento, sección 12](https://epaddock.indycar.com/docs/default-source/rules-regulations-and-policies/2026-indycar-rulebook.pdf#page=55). Los puntos de la Indy 500 incluyen los de clasificación según la fuente oficial. La tabla de reglas guarda los valores de referencia y los resultados conservan los puntos publicados.

Se usa el ID de piloto de IndyCar para sus registros de categoría y se deja el código FIA vacío. El dorsal se conserva por carrera. La inscripción de temporada resume el último equipo y dorsal observados. Las identidades compartidas con F1/F2 requieren mapeo explícito para consolidar sus perfiles.

La ruta de constructores de F1_App suma puntos de pilotos por equipo. Para IndyCar, ese agregado es distinto de los campeonatos oficiales de inscritos por auto y de fabricantes. La carga verifica el campeonato de pilotos y conserva los equipos de cada resultado.

## Consultas de comprobación

```sql
SELECT id_categoria,nombre FROM public.categoria WHERE lower(trim(nombre))='indycar';

SELECT c.nombre,t.anio,s.finalizada,s.clasificacion_verificada,
       co.posicion,p.nombre,p.apellido,co.puntos
FROM public.clasificacion_pilotos_oficial co
JOIN public.temporadas_categoria s USING(id_categoria,temporada_id)
JOIN public.categoria c USING(id_categoria)
JOIN public.temporada t ON t.id_temporada=co.temporada_id
JOIN public.piloto p ON p.id_piloto=co.piloto_id
WHERE lower(trim(c.nombre))='indycar' AND t.anio=2026
ORDER BY co.posicion;
```
