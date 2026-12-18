# Csoport: 33
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html
# Teszt: AOOTest-744_Adjust_chart_Chart_type_Line_Stack_series.html

Feature: Insert Table of Contents with Default Settings
  Scenario: Insert TOC with default settings
    Given I have opened a document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    And I click 'Insert-)Index and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly

Feature: Adjust Chart Type to Line Stack Series
  Scenario: Change chart type to line stack series
    Given I launch the application and create a spreadsheet document
    And I input the necessary data
    When I select a range from the data
    And I click Insert-)Chart
    And I click the Finish button
    Then a chart should be created on the selected range
    And I double-click the chart to enter chart edit mode
    When I click Layout-)Chart Type
    Then the Chart Type dialog should pop up
    When I check 'Line' in the left panel
    Then the line type should be displayed in the right panel
    When I select one type in the type list
    Then the chart should change to the selected Line type
    When I check the option 'Stack series' then choose 'On top' or 'Percent'
    Then the chart should change to the setting correctly
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting should not be lost
