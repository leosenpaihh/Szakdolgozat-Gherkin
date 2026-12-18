# Cluster: 85
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 85

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF_2.html
    Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF 2
        Given Launch application.
        Then AOO launched successfully.
        When Open excel sample file 'wildcard_countif.xls' with AOO.
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result.
        When Edit and save as Excel file, then open the sample file in excel.
        Then Operation successfully.
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        Then Not support for now.
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.

# Source: AOOTest-327_Meta_character_for_Excel_wildcard_COUNTIF.html
    Scenario: AOOTest-327 Meta character for Excel wildcard COUNTIF
        Given Launch application.
        Then AOO launched successfully.
        When Open excel sample file 'wildcard_countif.xls' with AOO.
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result.
        When Edit and save as Excel file, then open the sample file in excel.
        Then Operation successfully.
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        Then Not support for now.
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.

# Source: AOOTest-329_Meta_character_for_Excel_wildcard_DCOUNT.html
    Scenario: AOOTest-329 Meta character for Excel wildcard DCOUNT
        Given Launch AOO application.
        Then AOO launched successfully.
        When Open excel sample file 'wildcard_dcount.xls' with symphony.
        Then Sample file should be loaded successfully.
        When Check actual results.
        Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result.
        When Edit and save as Excel file, then open the sample file in excel.
        Then File should be opened successfully and no change when load it in excel..
        When Open this excel file in AOO and save as ODS file, then load it in symphony.
        Then File should be opened successfully and no change when load it in AOO..
        When Open this ods file in AOO and save as Excel file again, then load it in excel.
        Then File should be saved successfully and no change when load it in excel.
