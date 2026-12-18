# Csoport: 197
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-324_CoreFunctionFilter-Standard_Filter_Copy_result_to.html
# Teszt: AOOTest-323_CoreFunctionFilter-Standard_Filter_Case_sensitive.html
# Teszt: AOOTest-325_create_an_instant_filter_with_VLOOK_formula_with_the_sample_file.html

Feature: Core Function Filter

  Background:
    Given a spreadsheet document is created

  Scenario Outline: Create and input data in spreadsheet
    When the following data is input in range A1:C24
      | Month   | Sales |
      | <Data>  |
    Then the filter is applied

  Examples:
    | Data                        |
    | Jan                         |
    | Jan                         |
    | Jan                         |

  Scenario: Create a spreadsheet document and copy result
    When the following data is input in range A1:C24
      | Month   | Sales |
      | Jan     | 1200  |
      | Jan     | 1500  |
      | Jan     | 1800  |
      | Jan     | 1600  |
      | Jan     | 1200  |
      | Jan     | 1500  |

  Scenario: Create a spreadsheet document with additional data
    When the following data is input in range A1:C24
      | Month   | Sales |
      | Jan     | 1200  |
      | Jan     | 1500  |
      | Jan     | 1800  |
      | Jan     | 1600  |
      | Jan     | 1200  |
      | Jan     | 1500  |
      | Feb     | 1800  |

  Scenario: Create a new spreadsheet document with VLOOKUP
    When the following data is input in range A1:C24
      | Month   | Sales |
      | Jan     | 1200  |
      | Jan     | 1500  |
      | Jan     | 1800  |
