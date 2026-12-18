# Csoport: 53
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html

Feature: Animation and Table Creation in AOO

Background:
  Given I have an apache.org account

Scenario Outline: Check animation support in AOO
  When I open the sample document <document> in MS PowerPoint 2007
  Then I see the animation effect by playing it
  When I open the same document in AOO
  Then it can be opened successfully
  When I play it in AOO
  Then it displays the same animation as in MS PowerPoint

  Examples:
    | document                                                  |
    | FFCMS2007FFCSD_Animation_Teeter0020.pptx               |

Scenario: Create Table with Column Header in Section
  Given I create a new Text Document
  And I create a new Section in it
  When I select menu Table -> Insert -> Table
  Then the 'Create Table' dialog pops up
  When I check on 'Column Header' check box
  And I change Columns and Rows to '5'
  Then it changes successfully
  When I check on 'Repeats at the top of each page'
  And I change the 'The first (n) rows' to 2
  Then it changes successfully
  When I click OK button
  Then the 'Create Table' dialog closes and the table is created in the section successfully
  When I input some string in the first two rows
  Then the string's style is 'Bold' and the alignment is 'Center'
  When I undo/redo some times
  Then it undoes/redoes correctly
