# Cluster: 46
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 46
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-2180_Install_AOO_on_Mac.html
Feature: Install Apache OpenOffice on Mac

Scenario Outline: Install Apache OpenOffice on Mac and verify style functionality
Given the Apache OpenOffice dmg file is downloaded
When I install Apache OpenOffice using <method>
And I launch Apache OpenOffice and create a new writer document
Then the document is created successfully
And I input some text and enable Styles and Formatting dialog by pressing F11
Then the Styles and Formatting dialog pops up
And I click any style and select New from the context menu
And I input "NEW_Paragraph" in the name edit box of the Organizer tab and click OK
Then a new paragraph style named "NEW_Paragraph" is successfully created in the paragraph style list
And I select "NEW_Paragraph" style in the list, click Modify and switch to Outline & Numbering tab
And I select "Level 1" from Outline level and "Numbering 1" from Number Style and click OK
And I select some paragraphs and double click style "NEW_Paragraph" to apply it
Then the selected paragraphs are set to the default numbering
And I save to an odt file, reopen it with AOO, and check the numbering
Then the text in the document shows the same effect as the previous step

Examples:
| method |
| Drag and drop app to Application folder |
| Drag and drop app to Applications symlink folder |

