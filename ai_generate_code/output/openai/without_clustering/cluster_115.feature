# Cluster: 115
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-308_KeyBoardChart_AsianTypography.html
Feature: Keyboard Chart Asian Typography

  Background:
    Given a new document is created 
    And data is created for the document 
    And a chart is created using the data 
    And a title is inserted for the chart 

  Scenario: Format title in the chart and check Asian Typography settings
    When the chart is double clicked to enter edit mode 
    And the title is selected from the chart 
    And format title is selected from the context menu 
    And the Asian Typography page is accessed 
    And the tab or Alt+s keys are pressed 
    Then the checkbox "Apply spacing between Asian, Latin and Complex text cells" should be selectable 
    And JAWS should announce the new UI properly

# Source: AOOTest-309_KeyBoardChart_Include_value_hidden.html
Feature: Keyboard Chart Include Value Hidden

  Background:
    Given a new document is created with some data

  Scenario: Validate chart editing and hidden values inclusion
    When the data is used to create a chart
    And the chart is double clicked to enter edit mode
    And a data series is selected and right clicked to open the context menu
    And "Format data series" is selected from the context menu
    And the Options tab is opened
    And alt+V is pressed
    Then the checkbox "Include values from hidden cells" should be selected
    When tab is pressed
    Then the checkbox "Include values from hidden cells" could be selected
    When JAWS is listened to
    Then JAWS can announce the new UI properly

