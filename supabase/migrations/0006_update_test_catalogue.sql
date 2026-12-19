-- Update existing installations and add the revised EEG/EMG-NCS options.

update public.tests
set name = 'Short-duration EEG(1200)',
    short_code = 'EEG-SHORT',
    category = 'EEG',
    price = 1200,
    display_order = 10
where name = 'Digital EEG';

insert into public.tests (name, short_code, category, price, display_order)
values ('Long-duration EEG(3000)', 'EEG-LONG', 'EEG', 3000, 15)
on conflict (name) do update
set short_code = excluded.short_code,
    category = excluded.category,
    price = excluded.price,
    display_order = excluded.display_order;

insert into public.tests (name, short_code, category, price, display_order)
values ('EMG & NCS of Single Limb', 'EN-SL', 'EMG_NCS', 2500, 185)
on conflict (name) do update
set short_code = excluded.short_code,
    category = excluded.category,
    price = excluded.price,
    display_order = excluded.display_order;
