/*
	Funkcija uzklausu vykdymo supaprastinimui
*/

CREATE OR REPLACE FUNCTION public.agis_perskaiciuoti_sklypu_vertinimus()
    RETURNS void
    LANGUAGE 'sql'
AS $$

	-- Senu vertinimu istrynimas
	delete from sklypu_vertinimai;
	
	-- Nauju vertinimu iterpimas
	insert into sklypu_vertinimai (sklypo_id, vertinimo_teritorijos_id, persidengimo_dalis, persidengimo_reiksme, sukurimo_laikas, geom)
	select 
		s.id as sklypo_id,
		vt.id as vertinimo_teritorijos_id,
		st_area(	
			st_intersection(
				s.geom,
				vt.geom
			)
		) / st_area(s.geom) as persidengimo_dalis,
		vt.vertinimo_reiksme * st_area(	
			st_intersection(
				s.geom,
				vt.geom
			)
		) / st_area(s.geom) as persidengimo_reiksme,
		now() as sukurimo_laikas,
		st_intersection(
			s.geom,
			vt.geom
		) as geom
	from sklypai s
	join vertinimo_teritorijos vt on st_intersects(s.geom, vt.geom);

$$;

-- Funkcijos paleidimas

select agis_perskaiciuoti_sklypu_vertinimus();