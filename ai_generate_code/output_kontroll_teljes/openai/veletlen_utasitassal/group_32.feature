# Csoport: 32
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Cell Properties Number Format and Animation Support

  Background:
    Given a spreadsheet application is open

  Scenario Outline: Verify number format codes and their expected behavior
    Given a new spreadsheet is created
    When I enter a decimal into one cell, then select the cell
    And I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General as default, and the Format code field is disabled
    When I change the category
    Then the category is changed, the default format in format list is selected, and the related format code displays in Format code field
    When I enter my format code "<format_code>" into the Format code field
    Then the customized format code is entered, and the preview in the preview field should update properly
    When I make sure the customized format code is not duplicated with any pre-defined one, and click the Add button
    Then the new format is added into the format list of the related category
    When I click the OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur
    When I enter a decimal into one cell, then select the cell
    And I apply a customized format via dialog
    Then the specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same results should occur
    When I undo several times, then redo several times
    Then undo and redo should perform properly and customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly

    Examples:
      | format_code         |
      | ####.#;-000.0      |
      | #.000              |
      | #.0#               |
      | # ???/???          |
      | #.##;(0.##);0.0    |

  Scenario: Verify animation support for Shape Out Direction Diamond Shape Effect
    Given a sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx is opened in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify sorting functionality with multiple criteria
    Given the application is launched and a new spreadsheet document is created
    When I input some data and click Data -> Sort in the main menu
    Then the Sort dialog pops up
    When I select an item in 'Sort by' list and choose 'Ascending' then click OK
    Then the data is sorted by the selected item ascending
    When I undo and redo for several times
    Then it works correctly
    When I save and close the document
    And I re-open the document and select the data and click Data -> Sort again
    Then the Sort dialog appears again
    When I select another item in 'Then by' list and choose 'Descending' then click OK
    Then the data is sorted first by the selected item in ascending order and then sorted second by the selected item in descending order

  Scenario: Verify chart refresh functionality
    Given I create a chart in a Text Document, from the main menu click 'Insert -> Object -> Chart'
    Then the chart is created correctly
    When I double click the chart, and from the context menu select chart data
    Then the chart data dialog pops up
    When I modify the data, such as insert or delete a row, then click OK
    Then the chart is refreshed correctly
    When I press undo
    Then undo works correctly
    When I press redo
    Then redo works correctly
    When I double click the chart, enter edit mode
    And from the context, select chart type
    When I change chart type (among the same type, but different chart)
    Then the chart can change correctly
    When I press undo
    Then undo works correctly
    When I press redo
    Then redo works correctly
    When I repeat step 5-8 but select a different chart category
    Then the result is correct
