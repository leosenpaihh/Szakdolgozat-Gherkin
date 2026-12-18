# Csoport: 33
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html

Feature: Insert Table of Contents and Adjust Chart Settings

  Background:
    Given the application is launched and a document is opened

  Scenario: Insert Table of Contents with default settings
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    And I click 'Insert-)Index and Tables-)Indexes and Tables...'
    And I click the OK button
    Then a default Index and Table is inserted correctly

  Scenario Outline: Adjust chart type to Line with stacked series
    Given I input data into the document
    When I select a range from the data
    And I click Insert-)Chart
    And I click the Finish button
    And I double-click the chart to enter chart edit mode
    Then I click Layout-)Chart Type
    And I check '<ChartType>' in the left panel
    And I select one type in the type list
    And I check the option 'Stack series' then choose '<StackOption>'
    And I click OK
    Then I save and close the document
    And I re-open the document
    And the chart setting is not lost

  Examples:
    | ChartType | StackOption   |
    | Line      | On top        |
    | Line      | Percent       |
