/* Adapted from "King County Housing Source Code.sas" (Weetynn/housingdata-dm-i),
   lines 22-51: the `price` outlier pass -- the IQR-fence pattern the report
   repeats for 16 of the dataset's variables (bedrooms, sqft_living,
   sqft_lot, grade, condition, view, floors, waterfront, sqft_above,
   sqft_basement, yr_built, lat, long, sqft_living15, sqft_lot15 all follow
   this same PROC UNIVARIATE OUTPUT OUT= -> IF _N_=1 THEN SET -> IQR fence
   shape). `price` is the first and headline variable it's applied to.
   Original read `m_data.house`; here it reads the synthetic `house` sample
   built in autoexec.sas, seeded with two deliberate high/low outliers so
   the fence logic has something real to catch. PROC/DATA logic unchanged
   from the source. */

/* price VARIABLE */
*Compute quartiles for the 'price' variable;
PROC UNIVARIATE DATA=house;
    VAR price;
    OUTPUT OUT=OutliersPrice (RENAME=(price=OriginalPrice))
    Q1=Q1_price Q3=Q3_price;
RUN;

*Detect and store outliers for 'price' in the OutliersListPrice dataset;
DATA OutliersListPrice (keep=ObsNum OutlierValue);
    SET house;
    IF _N_ = 1 THEN SET OutliersPrice;

    IQR = Q3_price - Q1_price;
    LowerBound = Q1_price - 1.5 * IQR;
    UpperBound = Q3_price + 1.5 * IQR;

    /* Check if the price value is an outlier */
    IF price < LowerBound OR price > UpperBound THEN DO;
        ObsNum = _N_;
        OutlierValue = price;
        OUTPUT;
    END;

    DROP IQR LowerBound UpperBound Q1_price Q3_price;
RUN;

*Print detected outliers;
PROC PRINT DATA=OutliersListPrice;
RUN;
