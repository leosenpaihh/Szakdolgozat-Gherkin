# Csoport: 48
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu Drawing Object

  Background:
    Given a new spreadsheet document with data and a chart
    And chart title, grid, and data series are enabled

  Scenario: Context menu for drawing object inserted in chart
    Given a drawing object is inserted in the chart area
    When the drawing object is selected and right-clicked
    Then the context menu is displayed
    When Line is selected
    Then the Line dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again
    And Area is selected
    Then the Area dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied correctly

  Scenario: Context menu for drawing object copied from drawing document
    Given a drawing object is created in a drawing document and copied into the chart in edit mode
    When the drawing object is selected and right-clicked
    Then the context menu is displayed
    When Text Object Properties is selected
    Then the text object properties dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly
    When the drawing object is right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied to the shape correctly
