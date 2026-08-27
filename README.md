Filtering for cancellations, no customer ids and negative prices and quanitaties.

From exploration, these rows may overlap, so merging them together and count them.

Some of the negative prices are buisness expences such as 'PADS TO MACH ALL CUSHIONS' with 18 counts and 'OWL DOORSTOP' with 15 counts. There are also NULL values with a count of 4382.

There are 64 customers who never made a completed purchase, with customer_id='14337' having 36 cancellations.

Around 23% of customers make a second purchase in the following month. Activity then declines steadily until month 8, before rising again at months 11 and 12. This is consistent with seasonal repurchasing from a giftware retailer whose customers return the following Christmas.

This has a direct implication for how retention should be measured: a customer who buys each December is not churned in the intervening months, but month-by-month retention counts them as lost eleven times over.

The December 2009 cohort is excluded from all comparisons. As the first month in the dataset, it captures every pre-existing customer who happened to order that month and labels them new acquisitions. At 955 customers it is nearly triple the typical cohort size, and its retention runs roughly three times higher. This is not because December acquisitions are better, but because these are established customers misclassified as new. Including it would support the conclusion that December cohorts retain best, when the real finding is that long-standing customers retain best.

We find that the cohorts retention gradually falls then spikes in october or november. This suggests reperchasing is seasonal.
