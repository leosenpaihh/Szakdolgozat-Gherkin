# Csoport: 30
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-1834_Column_with_WordArt.html
# Teszt: AOOTest-689_Convert_table_to_text.html

Feature: AOO Tests

  Background:
    Given a user has opened AOO

  Scenario Outline: Test hidden text effect in documents
    When the user creates a new writer document
    And inputs some text and sets the hidden effect for the text
    And saves the document in <format>
    And closes and reopens the document to check the hidden effect
    Then it should display same with setting in step 2
    And the user closes AOO successfully

    Examples:
      | format  |
      | odt    |
      | doc    |

  Scenario: Check OOXML support with Underline style
    Given the user has an apache.org account to access the sample document
    When the user opens the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx in MS Word 2007
    And opens it in AOO
    Then it can be opened successfully
    And the following character styles in the document display the same between MS Word and AOO Writer

  Scenario: Convert table to text in document
    When the user creates a new Text Document, creates a table, and inputs some data in it
    And selects menu Table -> Convert -> Table to Text
    Then the Convert Table to Text dialog should pop up
    When the user chooses an option for separating text and clicks OK
    Then the conversion should be successful
    And the user can undo and redo successfully
    And the importance of manual steps is noted
