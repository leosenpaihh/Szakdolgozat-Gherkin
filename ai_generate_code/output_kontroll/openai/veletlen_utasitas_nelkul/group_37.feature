# Csoport: 37
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-51_Manual_Breaks_-_Line_break.html
# Teszt: AOOTest-178_PureText-Bold,Italic.html

Feature: Line Break Management in AOO Writer

  Background:
    Given the user has Apache OpenOffice installed

  Scenario: Insert and delete line breaks in AOO Writer
    When the user starts AOO Writer
    Then the application should start successfully
    When the user inputs some text with a line break, such as "Line1" followed by a line break
    Then the document should display the input successfully
    When the user moves the cursor to the end of a line and presses Delete to delete the line break
    Then the line break should be deleted and the string in the next line should move to the end of the line ahead of it
    When the user saves the document as an ODT file
    Then a line break can be inserted and deleted successfully
    When the user saves the document as a DOC file
    Then a line break can be inserted and deleted successfully


Feature: OOXML Support in AOO with Animation Effects

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Check OOXML (MS PowerPoint) support in AOO
    When the user opens the sample document FFCMS2007FFCSD_Animation_55.pptx from the SVN repository in MS PowerPoint 2007
    And the user plays the document using the main menu or by pressing F5
    Then the animation effect should be displayed
    When the user opens the same document in AOO
    Then it should be opened successfully
    When the user plays the document in AOO using the main menu or by pressing F5
    Then the animation effect should display the same as in MS PowerPoint
