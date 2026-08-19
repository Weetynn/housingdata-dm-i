/* Adapted from "King County Housing Source Code.sas" (Weetynn/housingdata-dm-i),
   lines 5-16: the opening PROC PRINT of the raw import, the working copy of
   `house`, and PROC CONTENTS on the metadata. Original read `m_data.house`;
   here it reads the `house` table built in autoexec.sas from a small
   synthetic sample of the same 21-column schema. Logic/PROC options
   unchanged from the source. */

*Print dataset;
proc print data = house;
run;

*Printing the Metadata;
proc contents data = house;
run;
