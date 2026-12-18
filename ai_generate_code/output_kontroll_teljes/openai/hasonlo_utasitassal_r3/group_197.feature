# Csoport: 197
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Spreadsheet Document Filtering

  Background:
    Given a user has created a spreadsheet document

  Scenario Outline: Standard Filter Copy Result
    When the user creates below data in range A1:C24
      | Month  |
      | Sales  |
      | <data> |
    Then the standard filter should function correctly

    Examples:
      | data                  |
      | Jan                   |
      | Jan                   |
      | Jan                   |
      | Jan                   |

  Scenario Outline: Standard Filter Case Sensitivity
    When the user inputs below data to A1:C24
      | Month  |
      | Sales  |
      | <data> |
    Then the standard filter should recognize case sensitivity

    Examples:
      | data                  |
      | Jan                   |
      | Jan                   |
      | Jan                   |
      | Feb                   |

  Scenario: Instant Filter with VLOOK Formula
    When the user inputs below data in range A1:C24
      | Month  |
      | Sales  |
      | Jan                   |
      | Jan                   |
      | Jan                   |
    Then the instant filter with VLOOK formula should function correctly
