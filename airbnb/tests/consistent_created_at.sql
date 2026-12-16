select fct.review_date, dl.created_at from {{ ref ('fct_reviews')}} fct
inner join {{ ref('dim_listings_cleansed')}} dl on fct.listing_id = dl.listing_id
where fct.review_date < dl.created_at