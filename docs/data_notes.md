# Data notes: ONS D7G7 (CPI annual rate, all items)

Explored on 3 December 2026 using the ONS JSON endpoint:
`https://www.ons.gov.uk/economy/inflationandpriceindices/timeseries/d7g7/mm23/data`

## Structure
- The response has `description`, `months`, `quarters` and `years`.
- `months` has 454 rows (1989 JAN to 2026 OCT), `quarters` has 151, `years` has 37.
- The pipeline only needs `months`.

## Fields in each monthly row
`date`, `value`, `label`, `year`, `month`, `quarter`, `sourceDataset`, `updateDate`

## What I noticed
- **Date format:** text like `1989 JAN` (year, space, three-letter month in capitals). It needs converting to a real date, for example with `pd.to_datetime(..., format="%Y %b")`.
- **Value type:** text, not a number (`'3.6'`). It needs converting to float.
- **Quarter field:** empty on monthly rows. This is normal, not missing data.
- **Blank values:** none found
- **Duplicate dates:** none
- **Latest month:** 2026 OCT = 3.6%, released 18 November 2026. Next release is 16 December 2026.
- **Compared with the ONS website:** yes
- **updateDate:** differs by row. Older rows were last updated in 2015, so the history is stable and only recent months change.

## Implications for the pipeline
1. Read `months` only and ignore `quarters` and `years`.
2. Convert `date` to a proper date and `value` to a number.
3. Skip rows with blank values and log them in the data-quality log.
4. Schedule the monthly refresh after the release date. 
5. Values can be revised, so the load must update existing rows, not only insert new ones.