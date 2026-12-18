# Csoport: 93
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents creation and protection

Scenario Outline: Create a Table of Contents with protection settings
  Given a new text document
  When I input 10 paragraphs and apply Heading 1 to Heading 10 styles to each paragraph
  And I open the Indexes and Tables dialog
  And I enter a title, select Table of Contents from the Type combo box, uncheck Protected against manual changes, and confirm
  Then the TOC is inserted with 10 levels and its text can be modified
  When I reopen the Indexes and Tables dialog by editing the TOC, check Protected against manual changes, set Evaluate to level to 5, and confirm
  Then the TOC content cannot be modified
  Examples:
    | Importance |
    | Manual     |

Scenario Outline: Create a Table of Contents from Index marks
  Given a new text document
  When I input 3 paragraphs and create index entries for each paragraph via the Entries dialog with Table of Content and Level selected
  And I open the Indexes and Tables dialog on the Index/Table tab
  And I uncheck Index marks and confirm
  Then the TOC is inserted and the 3 paragraphs are not in the TOC
  When I reopen the Indexes and Tables dialog by editing the TOC, check Index marks, and confirm
  Then the TOC is inserted and the 3 paragraphs are in the TOC
  Examples:
    | Importance |
    | Manual     |

Scenario Outline: Create a Table of Contents from Outline
  Given a new text document
  When I input 3 paragraphs and apply Heading 1 to Heading 3 styles to each paragraph
  And I open the Indexes and Tables dialog on the Index/Table tab
  And I uncheck Outline and confirm
  Then the TOC is inserted and the 3 paragraphs are not in the TOC
  When I reopen the Indexes and Tables dialog by editing the TOC, check Outline, and confirm
  Then the TOC is inserted and the 3 paragraphs are in the TOC
  Examples:
    | Importance |
    | Manual     |
