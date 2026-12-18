# Csoport: 48
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-730_Chart_ContextMenu_Drawing_Object_1.html
# Teszt: AOOTest-731_Chart_ContextMenu_Drawing_Object_2.html

Feature: Test context menu functionality for Drawing Objects in charts

  Background:
    Given I have a new spreadsheet document

  Scenario Outline: Verify context menu options for a drawing object in a chart
    When I <action1>
    And I <action2>
    And I <action3>
    And I <action4>
    And I <action5>
    Then <expected_result1>
    When I <action6>
    Then <expected_result2>

  Examples:
    | action1                                                    | action2                                                                      | action3                                                               | action4                                                   | action5                            | expected_result1                       | action6                               | expected_result2                       |
    | input some data and create a chart                       | Add chart title, grid, data series etc (All chart element should be enable) | Insert a drawing object in Chart area                                 | Select the inserted drawing object and right click Mouse | Select Line                        | Pop Up context menu as below picture | Select Area                            | Pop Up Area dialog                     |
    | input some data and create a chart                       | Add chart title, grid, data series etc (All chart element should be enable) | New a SD document, create a drawing object, copy this drawing obj to chart in SC (in chart edit mode) | Select the inserted drawing object and right click Mouse | Select Text Object Properties      | Pop Up context menu as below picture | Repeat step 4 and select Position and Size | Pop position and size dialog           |
