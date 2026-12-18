# Csoport: 48
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart context menu for drawing objects

  Scenario: Test context menu options for a drawing object inserted in a chart
    Given a new spreadsheet document with data and a chart
    And all chart elements are enabled including title, grid, and data series
    When a drawing object is inserted in the chart area
    And the inserted drawing object is selected and right-clicked
    Then a context menu is displayed
    When "Line" is selected from the context menu
    Then a Line dialog is displayed
    When changes are made in the Line dialog and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again
    And "Area" is selected from the context menu
    Then an Area dialog is displayed
    When changes are made in the Area dialog and OK is clicked
    Then the changes are applied correctly

  Scenario: Test text object properties and position/size from context menu for a drawing object pasted from a drawing document
    Given a new spreadsheet document with data and a chart
    And all chart elements are enabled including title, grid, and data series
    And a drawing object is created in a new drawing document and copied into the chart in the spreadsheet document
    When the pasted drawing object is selected and right-clicked
    Then a context menu is displayed
    When "Text Object Properties" is selected from the context menu
    Then a text object properties dialog is displayed
    When changes are made in the text object properties dialog and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again
    And "Position and Size" is selected from the context menu
    Then a Position and Size dialog is displayed
    When changes are made in the Position and Size dialog and OK is clicked
    Then the changes are applied to the shape correctly
