# Csoport: 34
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Insert Indexes and Tables with Different Types

  Scenario Outline: Insert an index of tables
    Given a new text document is created
    And several tables are inserted with different names and captions
    When the user opens the Indexes and Tables dialog from the Insert menu
    And the user enters a title and selects "<indexType>" from the Type combo box
    And the user selects "<displayType>" from the Display section and confirms with OK
    Then the "<indexType>" is inserted successfully

    Examples:
      | indexType       | displayType |
      | Index of Tables | References  |

  Scenario Outline: Insert an illustration index
    Given a new text document is created
    And several graphics are inserted with different names and captions
    When the user opens the Indexes and Tables dialog from the Insert menu
    And the user enters a title and selects "<indexType>" from the Type combo box
    And the user selects "<displayType>" from the Display section and confirms with OK
    Then the "<indexType>" is inserted successfully

    Examples:
      | indexType          | displayType |
      | Illustration Index | References  |

  Scenario Outline: Insert a user-defined index
    Given a new text document is created
    And the document contains paragraphs, graphics, tables, objects, and shapes
    When the user opens the Indexes and Tables dialog from the Create menu
    And the user enters a title and selects "<indexType>" from the Type combo box
    And the user checks options in the Create from section and confirms with OK
    Then the "<indexType>" table is inserted successfully

    Examples:
      | indexType    |
      | User-Defined |

  Scenario Outline: Insert a table of objects
    Given a new text document is created
    And several objects are inserted with different names and captions
    When the user opens the Indexes and Tables dialog from the Insert menu
    And the user enters a title and selects "<indexType>" from the Type combo box
    And the user checks object types and confirms with OK
    Then the "<indexType>" is inserted successfully

    Examples:
      | indexType        |
      | Table of Objects |
