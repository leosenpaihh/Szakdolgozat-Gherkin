# Csoport: 10
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: Chart Type and Animation Tests

  Background:
    Given I have an open document in the application

  Scenario: Adjust chart type to Net
    Given I launch the application and create a document
    And I input data with items and totals
    When I select a range from the data and click Insert -> Chart
    And I click the Finish button
    Then a chart is created on the selected range
    When I double-click the chart to enter edit mode
    Then I click Layout -> Chart Type
    And I check 'Net' in the left panel
    Then net type is displayed in the right panel
    When I select one type in the type list
    Then the chart changes to the selected Net type
    When I check the option 'Stack series' and choose 'On top' or 'Percent'
    Then the chart changes to the setting
    When I click OK
    And I save and close the document
    And I re-open the document
    Then the chart setting is not lost

  Scenario: Verify Red Color Teeter Effect in AOO
    Given I check OOXML (MS PowerPoint) support with Red Color Teeter Basic Emphasis Animation Effect
    When I open the sample document in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify Footnotes and Endnotes in AOO
    Given I check OOXML (MS Word) support with Footnotes & Endnotes (column)
    When I open the sample document in MS Word 2007
    Then I see the attached screenshot
    When I open it in AOO
    Then it can be opened successfully
    When I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1

  Scenario: Ensure cells are editable after switching
    Given I open the sample file
    When I select a value for Cell F19 on sheet1
    And I select F14 (Any cell from Cell F14 to F17)
    Then I try to enter the edit mode
    Then I verify cells in sheet1 are editable
    When I repeat the previous step several times
    Then the result remains the same

  Scenario: Verify TOC settings in AOO
    Given I verify Built-in TOC styles have the same look as in MS Word 2003
    When I check the TOC on the first page
    Then I compare it with that in MS Word 2003
    Then the TOC in AOO is the same with that in MS Word 2003
    When I update the TOC
    Then the TOC after update is the same as before update
