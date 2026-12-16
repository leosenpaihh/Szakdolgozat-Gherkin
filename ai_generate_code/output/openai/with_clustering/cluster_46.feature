# Cluster: 46
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 46
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-2180_Install_AOO_on_Mac.html
Feature: Install Apache OpenOffice on Mac

  Background:
    Given I have downloaded Apache OpenOffice

  Scenario: Install using Finder
    When I open two Finder windows
    And I select OpenOffice.org.dmg in one window
    And I open the Application folder in the other window
    And I drag and drop OpenOffice.org.app from OpenOffice.org.dmg to the Application folder
    Then the install process should not make trouble

  Scenario: Install using Symlink
    When I open OpenOffice.org.dmg
    And I drag and drop OpenOffice.org.app to the Application symlink folder
    Then the install process should not make trouble

  Scenario: Launch and create a new document
    When I launch Apache OpenOffice and create a new writer document
    Then it should open successfully

  Scenario: Enable Styles and Formatting
    When I input some text
    And I enable "Styles and Formatting" dialog by "F11"
    Then "Styles and Formatting" dialog should pop up

  Scenario: Create a new paragraph style
    When I click any style and from the context menu select "New" 
    And I input "NEW_Paragraph" in the name edit box
    And I click 'OK' to close the dialog
    Then a new paragraph style named "NEW_Paragraph" should be created in the paragraph style list

  Scenario: Modify the new paragraph style
    When I select "NEW_Paragraph" style in the paragraph style list
    And I click "Modify" from the context menu
    And I switch to "Outline & Numbering" tab
    And I select "Level 1" from "Outline level" list box
    And I select "Numbering 1" from "Number Style" list box
    And I click 'OK' button to close the dialog
    Then the paragraph style should be modified

  Scenario: Apply the new paragraph style
    When I select some paragraphs 
    And I double click style "NEW_Paragraph" from 'Styles and Formatting' dialog
    Then the selected paragraphs should have default numbering applied

  Scenario: Save and reopen the document
    When I save the document as an odt file
    And I reopen it with Apache OpenOffice
    Then the text in the document should show the same effect as previous step

