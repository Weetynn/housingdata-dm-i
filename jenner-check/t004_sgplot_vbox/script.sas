/* Adapted from "King County Housing Source Code.sas" (Weetynn/housingdata-dm-i),
   line 54-56: the PROC SGPLOT VBOX call used to visualize `price`
   distribution -- the same VBOX-per-variable pattern the report repeats
   for bedrooms, sqft_living, sqft_lot, grade, condition, view, floors,
   waterfront, sqft_above, sqft_basement, yr_built, lat, long,
   sqft_living15 and sqft_lot15. Original read `m_data.house`; here it reads
   the synthetic `house` sample built in autoexec.sas. PROC options
   unchanged from the source. */

*Visualize 'price' distribution with a boxplot;
PROC SGPLOT DATA=house;
    VBOX price;
RUN;
