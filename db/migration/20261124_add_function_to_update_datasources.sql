/*
	Funkcija duomenu naujinimui automatizuoti
*/

CREATE OR REPLACE FUNCTION public.agis_atnaujinti_vertinimo_teritorijas()
    RETURNS void
    LANGUAGE 'sql'
AS $$

	-- Istrinti senus STVK duomenis
	
	delete from vertinimo_teritorijos
	where saltinio_id = 1;
	
	-- Atnaujinti STVK duomenis

	insert into vertinimo_teritorijos(saltinio_id, saltinio_objekto_id, saltinio_pavadinimas, geom)
	select
		1,
		id as saltinio_objekto_id,
		"PAVADINIMAS" as saltinio_pavadinimas,
		geom
	from duomenu_saltiniai.stvk_draustiniai;
	
	insert 
	into vertinimo_teritorijos(saltinio_id, saltinio_objekto_id, saltinio_pavadinimas, geom)
	select
		1,
		id as saltinio_objekto_id,
		"PAVADINIMAS" as saltinio_pavadinimas,
		geom
	from duomenu_saltiniai.stvk_parkai;

	-- Jeigu reiketu naujinti ir kitu saltiniu duomenis, toliau testi sia funkcija

$$;

-- Funkcijos paleidimas

select agis_atnaujinti_vertinimo_teritorijas();