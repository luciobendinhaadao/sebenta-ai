-- Sebenta.ai: notas das frequências
-- Executar uma única vez no SQL Editor do projecto Supabase ligado à aplicação.
alter table public.subjects
  add column if not exists grade_1 numeric(4,2),
  add column if not exists grade_2 numeric(4,2);

alter table public.subjects
  add constraint subjects_grade_1_range
    check (grade_1 is null or (grade_1 >= 0 and grade_1 <= 20)) not valid,
  add constraint subjects_grade_2_range
    check (grade_2 is null or (grade_2 >= 0 and grade_2 <= 20)) not valid;

alter table public.subjects validate constraint subjects_grade_1_range;
alter table public.subjects validate constraint subjects_grade_2_range;
