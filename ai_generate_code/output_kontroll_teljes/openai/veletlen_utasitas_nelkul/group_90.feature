# Csoport: 90
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-620_AutoText_-_Add_path.html
# Teszt: AOOTest-1870_Comments_font_style.html

Feature: Auto Text and Comments Functionality

  Background:
    Given the user has access to the necessary documents

  Scenario: Adding paths in Auto Text
    Given a new text document is opened
    When the user selects the menu Edit and chooses Auto Text
    Then the Auto Text dialog should pop up
    When the user clicks the Path button
    Then the Select Paths dialog should pop up
    When the user clicks the Add button, selects a path named path1, and clicks OK
    Then the path1 should be added to the list
    When the user reopens the Select Paths dialog
    Then the path1 should exist in the list
    When the user clicks the Add button and adds another path named path2
    Then the path2 should be added to the list
    When the user clicks the Cancel button
    Then the Select Paths dialog should be closed
    When the user reopens the Select Paths dialog
    Then the path2 should not be in the list
    When the user repeats steps to add other paths
    Then the paths should be added successfully
    When the user clicks the Categories button on the Auto Text dialog and then clicks the combo box Path
    Then all paths in the Path dialog should be listed

  Scenario: Checking font style in comments
    Given the user checks OOXML(MS Word) support with feature Comments (font style) in AOO
    When the user opens the sample document FFCMS2007FFCSW_Comment_fontstyle0000.docx in MS Word 2007
    Then it should be opened successfully
    When the user opens the same document in AOO
    Then it should also be opened successfully
    When the user checks the font style of text in the comment in both applications
    Then the display should be the same between MS Word and AOO Writer
