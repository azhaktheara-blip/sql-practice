# Simulated datasets and data dictionary

All records here are synthetic, generated solely for learning. Names and organizations are fictional. No data represents actual guests, farmers, customers, market prices, experiments, or company results.

## Hotel (`hotel/`)

| File | Grain | Important columns |
| --- | --- | --- |
| properties.csv | one property | property_id, property_name, city, total_rooms |
| room_types.csv | one room category | room_type_id, type_name, base_rate |
| rooms.csv | one physical room | room_id, property_id, room_type_id |
| channels.csv | one booking channel | channel_id, channel_name |
| guests.csv | one guest | guest_id, segment |
| bookings.csv | one booking | booking_id, guest_id, channel_id, booking_date, check_in, check_out, status |
| payments.csv | one payment record | payment_id, booking_id, amount, payment_status |

Cancelled bookings have no payment. Completed and checked-out bookings may have one settled payment. Booking dates use ISO 8601; check-out is exclusive when calculating room nights.

## Farmer price pipeline (`farmers/`)

| File | Grain | Important columns |
| --- | --- | --- |
| farmers.csv | one farmer | farmer_id, farmer_name, province |
| products.csv | one product | product_id, product_name, unit |
| price_observations.csv | one observed farmer/product/date/market quote | observation_id, farmer_id, product_id, observation_date, market_name, price_per_unit, currency |

Two price rows intentionally repeat the same farmer/product/date/market business key with different observation IDs; the pipeline demonstrates deterministic deduplication.

## Cohorts and experiment (`experiments/`)

| File | Grain | Important columns |
| --- | --- | --- |
| experiment_assignments.csv | one user assigned to one arm | experiment_id, user_id, assigned_at, variant |
| experiment_events.csv | one user event | event_id, experiment_id, user_id, event_at, event_name |

Use assigned users as the experiment denominator, including assigned users without a conversion event.
