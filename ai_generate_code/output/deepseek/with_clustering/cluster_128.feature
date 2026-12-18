# Cluster: 128
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Context Menu Operations

  Background:
    Given a new spreadsheet document is created with data and a chart
    And all chart elements are enabled

  Scenario: Context menu operations on a data series with trend line
    When the user selects a legend
    And right-clicks to open the context menu
    Then the context menu is displayed
    When the user selects "Create Trend Line"
    Then a trend line is created successfully
    When the user selects the trend line and right-clicks
    Then the context menu is displayed
    When the user selects "Format Trend Line"
    Then the Trend Line dialog is displayed
    When the user makes changes and clicks OK
    Then the changes are applied to the trend line

  Scenario: Trend line equation context menu operations
    Given a trend line exists on the chart
    When the user right-clicks the trend line and selects "Create Trend Line Equation"
    Then the equation is created correctly
    When the user right-clicks the trend line again
    Then the context menu displays "Format Trend Line Equation" and "Delete Trend Line Equation"
    When the user selects "Format Trend Line Equation"
    Then the Format Trend Line Equation dialog is displayed
    When the user makes changes and clicks OK
    Then the settings are applied correctly
    When the user selects "Delete Trend Line Equation"
    Then the trend line equation is deleted correctly

  Scenario: R2 and trend line equation context menu operations
    Given a trend line with R2 and equation exists on the chart
    When the user right-clicks the equation text box
    Then the context menu is displayed
    When the user selects "Delete R2"
    Then the R2 is deleted correctly
    When the user right-clicks the equation text box again
    Then the context menu is displayed
    When the user selects "Position and Size"
    Then the Position and Size dialog is displayed
    When the user makes changes and clicks OK
    Then the changes are applied correctly

  Scenario: Context menu operations on a data series
    When the user selects a data series
    Then the data series is selected correctly
    When the user right-clicks the data series
    Then the context menu is displayed
    When the user selects "Create Trend Line"
    Then the Trend Line dialog is displayed
    When the user makes changes and clicks OK
    Then a trend line is created for the data series

  Scenario: Mean value line context menu operations
    Given a trend line exists for the data series
    When the user selects the data series and right-clicks
    Then the context menu displays "Format Trend Line" and "Delete Trend Line"
    When the user selects "Create Mean Value Line"
    Then a mean value line is added
    When the user right-clicks the data series again
    Then the context menu displays "Format Mean Value Line"
    When the user selects "Format Mean Value Line"
    Then the Format Mean Value Line dialog is displayed
    When the user makes changes and clicks OK
    Then the settings are applied

  Scenario: Y error bars context menu operations
    Given a mean value line exists for the data series
    When the user selects the data series and right-clicks
    Then the context menu displays "Create Y Error Bars"
    When the user selects "Create Y Error Bars"
    Then the Y Error Bars dialog is displayed
    When the user makes changes and clicks OK
    Then the settings are applied correctly
    When the user right-clicks the data series again
    Then the context menu displays "Format Y Error Bars"

  Scenario: Delete chart elements via context menu
    Given trend line, trend line equation, mean value line, and Y error bars exist
    When the user right-clicks the data series and selects "Delete Trend Line"
    Then the trend line is deleted successfully
    When the user right-clicks the data series and selects "Delete Trend Line Equation"
    Then the trend line equation is deleted successfully
    When the user right-clicks the data series and selects "Delete Mean Value Line"
    Then the mean value line is deleted successfully
    When the user right-clicks the data series and selects "Delete Y Error Bars"
    Then the Y error bars are deleted successfully