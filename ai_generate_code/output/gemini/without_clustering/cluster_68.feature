# Cluster: 68
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-177_PureText-StrikeThrough.html
Feature: Pure Text Strikethrough

  Background:
    Given I open AOO

  Scenario: Test set strikethrough for text
    Given I create a new writer document
    When I input some text and set strikethrough with line style BOLD
    And I repeat the setting for 6 times with line styles DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    And I save to odt, close and reopen to check the strikethrough setting
    Then the strikethrough setting should be the same as the setting in previous steps
    And I save to doc, close and reopen to check the strikethrough setting
    Then the strikethrough setting should be the same as the setting in previous steps
    And I close AOO

# Source: AOOTest-176_PureText-Spacing.html
Feature: Pure Text Spacing

  Background:
    Given open AOO
    And new a writer document

  Scenario Outline: Test set spacing between text
    When input some text, and set spacing as <spacing_type> between text
    And save to odt, close and reopen to check the spacing setting
    Then the spacing should be same with setting
    And save to doc, close and reopen to check the spacing setting
    Then the spacing should be same with setting

    Examples:
      | spacing_type |
      | condensed    |
      | expanded     |
      | normal       |

  Scenario: Close AOO
    Then close AOO

# Source: AOOTest-179_PureText-Underline.html
Feature: Pure Text Underline Formatting

Scenario: Verify underline and underline color settings for pure text
Given open AOO
And create a new writer document
When input some text
And set underline with style DOUBLE and a specific line color
And repeat setting underline with styles WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, and DOUBLEWAVE for 18 times
And save the document to ODT format
And close the document
And reopen the ODT document
Then the underline settings match the original settings
And save the document to DOC format
And close the document
And reopen the DOC document
Then the underline settings match the original settings
And close AOO

