select
    isbn,
    title,
    author,
    release_year,
    publisher
from {{ ref('stg_books') }}