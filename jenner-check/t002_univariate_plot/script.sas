/* Adapted from "King County Housing Source Code.sas" (Weetynn/housingdata-dm-i),
   line 19-20: PROC UNIVARIATE PLOT across all 21 variables of `house`, used
   in the report to summarize distribution shape (mean/variance/skewness/
   kurtosis/percentiles) before the per-variable outlier passes. Original
   read `m_data.house`; here it reads the synthetic `house` sample built in
   autoexec.sas. PROC options unchanged. */

*Using PROC UNIVARIATE on all variables;
proc univariate plot data = house;
run;
