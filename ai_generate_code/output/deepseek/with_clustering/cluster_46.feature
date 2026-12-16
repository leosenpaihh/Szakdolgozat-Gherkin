# Cluster: 46
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 46
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-2180_Install_AOO_on_Mac.html
Feature: Install Apache OpenOffice on Mac

  Scenario: Install AOO via drag and drop to Application folder
    Given the Apache OpenOffice dmg file has been downloaded
    When I open two Finder windows
    And I select the OpenOffice.org.dmg in one window
    And I open the Application folder in the other window
    And I drag and drop the OpenOffice.org.app from the OpenOffice.org.dmg to the Application folder
    Then the install process should complete without trouble

  Scenario: Install AOO via drag and drop to symlink Application folder
    Given the Apache OpenOffice dmg file has been downloaded
    And the OpenOffice.org.dmg contains an Application folder that is a symlink
    When I drag and drop the OpenOffice.org.app to the symlink Application folder
    Then the install process should complete without trouble

  Scenario: Create a new paragraph style with numbering
    Given Apache OpenOffice is launched and a new Writer document is created
    When I input some text
    And I enable "Styles and Formatting" dialog by pressing "F11"
    Then the "Styles and Formatting" dialog should pop up
    When I click any style and from the context menu select "New" to create a new paragraph style
    And I input "NEW_Paragraph" in the name edit box in the Organizer tab
    And I click OK to close the dialog
    Then a new paragraph style named "NEW_Paragraph" should be successfully created in the paragraph style list
    When I select "NEW_Paragraph" style in the paragraph style list of the "Styles and Formatting" dialog
    And I click "Modify" from the context menu and switch to the "Outline & Numbering" tab
    And I select "Level 1" from the "Outline level" list box
    And I select "Numbering 1" from the "Number Style" list box
    And I click OK to close the dialog
    And I select some paragraphs and double click the "NEW_Paragraph" style from the "Styles and Formatting" dialog to apply the style
    Then the selected paragraphs should be set to default numbering
    When I save to an odt file and reopen it with AOO and check the numbering
    Then the text in the document should show the same effect as the previous step

