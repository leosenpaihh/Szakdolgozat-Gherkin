# Csoport: 26
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Editing

  Background:
    Given a new text document with 3 paragraphs styled as Heading 1 to Heading 3

  Scenario Outline: Editing the Table of Contents Background
    When I select the menu Insert > Indexes and Tables > Indexes and Tables in the Background tab
    Then the Indexes and Tables dialog pops up
    When I select <BackgroundType> and click OK
    Then the TOC is inserted
    When I edit the TOC, select Background tab and choose <EditOption>, click OK
    Then <ExpectedResult>

    Examples:
      | BackgroundType | EditOption              | ExpectedResult                          |
      | Color          | another color           | Successfully                            |
      | Graphic        | Area option             | The background is covered by the stretched graphic |
      | Graphic        | Position option, Left   | Successfully                            |

  Scenario Outline: Editing the Table of Contents Entries Structure
    When I select the menu Insert > Indexes and Tables in the Entries tab
    And I select Level 1
    Then the Indexes and Tables dialog pops up
    When I click T button in Structure and change Fill character to _, click OK
    Then the TOC is inserted with tab stop becoming _
    When I edit the TOC, select Entries tab and apply other style to the buttons of structures, click OK
    Then Successfully

    Examples:
      | FillCharacter | ExpectedResult         |
      | _             | Successfully           |
