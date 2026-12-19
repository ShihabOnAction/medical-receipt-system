-- Remove prices from EEG display names while keeping prices in the price column.

update public.tests
set name = 'Short-duration EEG',
    short_code = 'EEG-SHORT',
    category = 'EEG',
    price = 1200,
    display_order = 10
where name in ('Short-duration EEG(1200)', 'Digital EEG');

update public.tests
set name = 'Long-duration EEG',
    short_code = 'EEG-LONG',
    category = 'EEG',
    price = 3000,
    display_order = 15
where name = 'Long-duration EEG(3000)';
