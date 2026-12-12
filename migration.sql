begin;
alter table public.bottles add column if not exists brand text, add column if not exists expression text;
update public.bottles set brand=name where brand is null;
commit;
