# Csoport: 102
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-341_Sort_Options_Copy_sort_results_to.html
# Teszt: AOOTest-347_Sort_Options_Multiple_sort_data_overlap.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html

Feature: Sort Options

  Background: 
    Given Launch application then create a sc document.
  
  Scenario Outline: Verify sorting functionality
    When Input some data into document.
    And Set focus in this data range and click Data-)Sort.
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose '<sort_order>'.
    Then Verify data is sorted <sort_result>.
    And Undo * Redo for several times.
    Then Work correctly.
    When Input another data into same sheet.
    And Set focus in data2 and click Data-)Sort.
    Then Sort dialog pops up.
    When Select an item in 'Sort by' list and choose '<sort_order>'.
    Then Verify data is sorted <sort_result>.
    And Save * close document.
    And Reopen document.
    Then <sort_validation>.

  Examples:
    | sort_order  | sort_result              | sort_validation                          |
    | Ascending   | according to the setting | Sort is not lost                        |
    | Ascending   | according to the setting | Sort result and parameter are not lost  |
