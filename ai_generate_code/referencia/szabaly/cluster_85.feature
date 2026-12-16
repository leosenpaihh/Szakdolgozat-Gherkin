# Cluster: 85
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 85

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
    Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF 2
        Given Launch application.
        When Open excel sample file 'wildcard_countif.xls' with AOO.
        When Check actual results.
        When Edit and save as Excel file, then open the sample file in excel.
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
    Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF
        Given Launch application.
        When Open excel sample file 'wildcard_countif.xls' with AOO.
        When Check actual results.
        When Edit and save as Excel file, then open the sample file in excel.
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.

# Source: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html
    Scenario: AOOTest-329 Meta character for Excel wildcard DCOUNT
        Given Launch AOO application.
        When Open excel sample file 'wildcard_dcount.xls' with symphony.
        When Check actual results.
        When Edit and save as Excel file, then open the sample file in excel.
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.
