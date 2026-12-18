# Cluster: 68
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-177_PureText-StrikeThrough.html
Feature: Test Strikethrough for Text in AOO

  Background: 
    Given I open AOO

  Scenario: Set strikethrough text and verify settings
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set strikethrough with line style BOLD
    Then the setting should be applied successfully
    When I repeat the strikethrough setting for 6 times with line styles DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    Then each setting should be applied successfully
    When I save the document as ODT
    And I close and reopen the document
    Then the strikethrough setting should be the same as the settings applied in the previous steps
    When I save the document as DOC
    And I close and reopen the document
    Then the strikethrough setting should be the same as the settings applied in the previous steps
    When I close AOO
    Then AOO should close successfully

# Source: AOOTest-176_PureText-Spacing.html
Feature: Test set spacing between text

  Background:
    Given open AOO

  Scenario: Verify spacing settings in different formats
    When I create a new writer document
    Then new successfully
    
    When I input some text and set spacing as condensed between text
    Then setting successfully
    
    When I repeat the previous step for 2 times and set spacing with expanded, normal
    Then setting successfully
    
    When I save the document to ODT and close it
    Then I reopen the document to check the spacing setting
    Then it should be the same as the setting in the previous steps
    
    When I save the document to DOC and close it
    Then I reopen the document to check the spacing setting
    Then it should be the same as the setting in the previous steps
    
    When I close AOO
    Then close successfully

# Source: AOOTest-179_PureText-Underline.html
Feature: Test Underline and Underline Color for Pure Text

  Background: 
    Given open AOO

  Scenario: Test underline settings
    Given new a writer document
    Then new successfully
    When input some text, and set underline with the line style DOUBLE, and line color
    Then setting successfully
    And repeat step 2 for 18 times, and set line style WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    Then setting successfully
    When save to odt
    And close and reopen to check the underline setting
    Then same with setting in step 2 & 3
    When save to doc
    And close and reopen to check the underline setting
    Then same with setting in step 2 & 3
    When close AOO
    Then close successfully

