/* Adapted from "King County Housing Source Code.sas" (Weetynn/housingdata-dm-i),
   lines 96-103: the `filtered_bedrooms` step -- an IN-list subset of `house`
   isolating the high-bedroom-count outliers (6, 7, 8 bedrooms) flagged by
   the preceding IQR pass, then printed. The same IN-list-filter-then-print
   shape recurs for filtered_living (sqft_living) and filtered_data
   (sqft_lot) later in the report. Original read `m_data.house`; here it
   reads the synthetic `house` sample built in autoexec.sas, which includes
   a deliberate 8-bedroom row so the filter has something real to select.
   Logic unchanged from the source. */

/* Create a new dataset with the filtered observations */
data filtered_bedrooms;
    set house;
    if bedrooms in (6, 7, 8);
run;

/* Print the filtered observations */
proc print data=filtered_bedrooms;
run;
