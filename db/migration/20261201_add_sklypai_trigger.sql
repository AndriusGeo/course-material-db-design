create or replace function sklypai_atnaujinti_plota_ir_laika()
returns trigger
language plpgsql
as $$
begin
	new.plotas := st_area(new.geom);

	if tg_op = 'UPDATE' then
		new.atnaujinimo_laikas := now();
	end if;

	return new;
end;
$$;

create or replace trigger sklypai_plotas_ir_laikas
before insert or update on sklypai
for each row
execute function sklypai_atnaujinti_plota_ir_laika();
