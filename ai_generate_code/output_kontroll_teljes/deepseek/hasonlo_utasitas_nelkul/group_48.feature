# Csoport: 48
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Chart Context Menu for Drawing Objects

  Scenario: Test context menu functions for an inserted drawing object in a chart
    Given a new sc document with data and a chart
    And chart title, grid, and data series are enabled
    When a drawing object is inserted in the chart area
    And the inserted drawing object is selected and right-clicked
    Then a context menu should pop up
    When the Line option is selected
    Then the Line dialog should appear
    And changes are applied to the shape after clicking OK
    When the drawing object is selected and right-clicked again
    And the Area option is selected
    Then the Area dialog should appear
    And changes are applied after clicking OK

  Scenario: Test context menu functions for a copied drawing object in a chart
    Given a new sc document with data and a chart
    And chart title, grid, and data series are enabled
    And a drawing object is created in a new SD document and copied to the chart in edit mode
    When the pasted drawing object is selected and right-clicked
    Then a context menu should pop up
    When Text Object Properties is selected
    Then the Text Object Properties dialog should pop up
    And changes are applied after clicking OK
    When the drawing object is selected and right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog should pop up
    And changes are applied after clicking OK
