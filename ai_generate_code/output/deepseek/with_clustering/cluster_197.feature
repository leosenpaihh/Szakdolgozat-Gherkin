# Cluster: 197
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Spreadsheet Standard Filter Functionality

  Scenario: Copy filter result to another location
    Given a spreadsheet document is created
    And the following data is entered in range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
    When a standard filter is applied
    And the filter result is copied to another location
    Then the filtered result should be copied correctly

  Scenario: Standard filter with case sensitive option
    Given a spreadsheet document is created
    And the following data is entered in range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
      | Jan   | 1600  |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Feb   | 1800  |
    When a standard filter is applied with case sensitivity enabled
    Then the filter should respect case sensitivity

  Scenario: Create instant filter with VLOOKUP formula
    Given a new spreadsheet document is created
    And the following data is entered in range A1:C24
      | Month | Sales |
      | Jan   | 1200  |
      | Jan   | 1500  |
      | Jan   | 1800  |
    When an instant filter is created using a VLOOKUP formula
    Then the instant filter should work correctly with the sample file