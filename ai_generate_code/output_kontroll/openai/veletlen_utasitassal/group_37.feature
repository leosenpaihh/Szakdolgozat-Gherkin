# Csoport: 37
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: AOO Testing

  Background:
    Given the user has an apache.org account

  Scenario Outline: Insert and delete line breaks in AOO Writer
    When the user starts AOO Writer
    Then it starts successfully
    And the user inputs some text with a line break, such as "<text>"
    Then the document will look like:
    When the user moves the cursor to the end of a line and presses Delete
    Then the line break is deleted and the string from the next line comes to the end of the line ahead of it
    When the user saves the document as "<file_format>"
    Then the line break can be inserted and deleted successfully

    Examples:
      | text                       | file_format |
      | Line1                     | ODT         |
      | Line1                     | DOC         |

  Scenario: Check OOXML support with Grow with Color Basic Emphasis Animation Effect
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_55.pptx" in MS PowerPoint 2007
    When the user plays it by main menu or presses F5
    Then the animation effect is visible
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays it by main menu or presses F5
    Then it displays the same animation effect as in MS PowerPoint
