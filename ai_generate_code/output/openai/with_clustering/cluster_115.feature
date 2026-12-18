# Cluster: 115
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Keyboard Chart Functionality

  Background:
    Given a document is created with some data

  Scenario Outline: Test keyboard chart functionality
    When <action1>
    And <action2>
    And <action3>
    And <action4>
    And <action5>
    Then <check1>
    And <check2>
    And <check3>

  Examples:
    | action1                                             | action2                                                                 | action3                                               | action4                                                                   | action5                                  | check1                                                   | check2                                         | check3                       |
    | New a sc document and create some data            | Using the data create a chart and insert a title                       | Double click the chart, enter edit mode              | select the title and from context menu select format title               | Go to Asian Typography page              | Check box Apply spacing between Asian, Latin and Complex text cells could be selected   | JAWS can announce the new UI properly. |                            |
    | New a sc document and create some data            | Using the data create a chart                                          | Double click the chart, enter edit mode              | Select a data series and right click mouse, from context menu select Format data series | Go to Options tab, Press alt+V          | Check box Include values from hidden cells is select    | JAWS can announce the new UI properly. |                            |