select
    trim(isbn) as isbn,
    nullif(regexp_replace(trim(title), '[^\x20-\x7E]', '', 'g'), '') as title,
    nullif(regexp_replace(trim(author), '[^\x20-\x7E]', '', 'g'), '') as author,
    nullif(trim(year), '') as release_year,
    nullif(regexp_replace(trim(publisher), '[^\x20-\x7E]', '', 'g'), '') as publisher
from {{ source('bronze', 'books') }}
where trim(isbn) is not null and trim(isbn) <> ''