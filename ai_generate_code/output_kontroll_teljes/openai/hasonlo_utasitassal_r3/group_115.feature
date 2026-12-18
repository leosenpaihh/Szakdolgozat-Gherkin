# Csoport: 115
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Keyboard Chart Accessibility Testing

  Background:
    Given a new spreadsheet document is created

  Scenario Outline: Test chart functionality with Asian Typography
    When <action>
    Then <result>

    Examples:
      | action                                                                                   | result                                                              |
      | Using the data create a chart and insert a title                                        |                                                                    |
      | Double click the chart, enter edit mode                                                 |                                                                    |
      | select the title and from context menu select format title                               |                                                                    |
      | Go to Asian Typography page                                                               |                                                                    |
      | Press tab or press Alt+s                                                                  | Check box Apply spacing between Asian, Latin and Complex text cells could be selected |
      | Listen to JAWS.                                                                           | JAWS can announce the new UI properly.                              |

  Scenario Outline: Test chart functionality including values from hidden cells
    When <action>
    Then <result>

    Examples:
      | action                                                                                   | result                                                              |
      | Using the data create a chart                                                           |                                                                    |
      | Double click the chart, enter edit mode                                                 |                                                                    |
      | Select a data series and right click mouse, from context menu select Format data series |                                                                    |
      | Go to Options tab, Press alt+V                                                           | Check box Include values from hidden cells is select                |
      | Press tab                                                                                | Check box Include values from hidden cells could be selected        |
      | Listen to JAWS.                                                                           | JAWS can announce the new UI properly.                              |
