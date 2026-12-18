# Cluster: 85
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Meta Character for Excel Wildcard Functionality

  Background:
    Given the user has AOO application installed

  Scenario Outline: Test Excel sample file with wildcards
    When Launch application
    Then AOO launched successfully
    When Open excel sample file '<sample_file>' with AOO
    Then Sample file should be loaded successfully
    When Check actual results
    Then Formulas with wildcard '*'; '?'; '~' can work correctly as expected result
    When Edit and save as Excel file, then open the sample file in excel
    Then Operation successfully
    When Open this excel file in AOO and save as ODS file, then load it in symphony
    Then Not support for now
    When Open this ods file in AOO and save as Excel file again, then load it in excel
    Then File should be saved successfully and no change when load it in excel

  Examples:
    | sample_file                      |
    | wildcard_countif.xls            |
    | wildcard_countif.xls            |
    | wildcard_dcount.xls             |