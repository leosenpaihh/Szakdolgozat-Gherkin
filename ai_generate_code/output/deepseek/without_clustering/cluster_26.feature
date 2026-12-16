# Cluster: 26
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-660_TOC_-_Background_-_Color.html
Feature: TOC Background Color

Scenario: Insert and edit TOC background color
Given a new Text Document is created and 3 paragraphs are input with Heading 1, Heading 2, and Heading 3 styles applied respectively
When the menu "Insert-Indexes and Tables-Indexes and Tables-Background tab" is selected
Then the Indexes and Tables dialog pops up
When a color is selected and OK is clicked
Then the TOC is inserted
When the TOC is edited, the Background tab is selected, another color is selected, and OK is clicked
Then the operation succeeds

# Source: AOOTest-665_TOC_-_Entries_Structures.html
Feature: TOC Entries Structures

  Scenario: Change TOC entry structure fill character and apply styles
    Given a new Text Document is open
    When I input 3 paragraphs and apply Heading 1 to Heading 3 style to each paragraph respectively
    And I select menu Insert-Indexes and Tables-Indexes and Tables and in the Entries tab select Level 1
    Then the Indexes and Tables dialog pops up
    When I click the T button in Structure and change the Fill character to "_" and click OK
    Then the TOC is inserted and the tab stop becomes "_"
    When I edit the TOC and select the Entries tab and apply other styles to the buttons of structures and click OK
    Then the styles are applied successfully

# Source: AOOTest-661_TOC_-_Background_-_Graphic.html
Feature: TOC Background Graphic

Scenario: Verify TOC background graphic settings
  Given a new Text Document is created
  And 3 paragraphs are input
  And Heading 1-3 style is applied to each paragraph
  When the user selects menu Insert-Indexes and Tables-Indexes and Tables-Background tab
  Then the Indexes and Tables dialog pops up
  When the user selects Graphic from Background type
  Then the TOC is inserted
  When the user edits the TOC, selects Background tab, selects Area option and clicks OK
  Then the background is covered by the stretched graphic
  When the user edits the TOC, selects Background tab, selects Position option, clicks a position such as Left and clicks OK
  Then the operation is successful

