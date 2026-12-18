# Cluster: 171
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Table formatting persistence in Writer documents

  Background:
    Given AOO is open

  Scenario Outline: Table background color persists after saving to ODT and reopening
    When I create a new writer document
    And I insert a table and set the table background color
    And I save to odt, close and reopen the document
    Then the table background color should be the same as the original setting

  Scenario Outline: Table row height persists after saving to ODT and reopening
    When I create a new writer document
    And I insert a table
    And I set the table first row height and uncheck autoheight
    And I save to odt, close and reopen the document
    Then the table first row height should be the same as the original setting
    And autoheight should not be checked

  Scenario Outline: Table border persists after saving to ODT and reopening
    When I create a new writer document
    And I insert a table and set the table border top, bottom, left, right, horizontal and vertical lines including line color and line style
    And I save to odt, close and reopen the document
    Then the table border setting should be the same as the original setting