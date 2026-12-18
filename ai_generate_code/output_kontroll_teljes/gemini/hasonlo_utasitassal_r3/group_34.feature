# Csoport: 34
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Create Indexes and Tables in Text Document

Background:
  Given a new text document is opened

Scenario Outline: Insert specific Index or Table type
  Given multiple items of type "<item_type>" are inserted with captions
  When the user selects Insert, Indexes and Tables, Indexes and Tables
  And the user selects "<index_type>" from the Type combo box
  And the user configures the index settings and clicks OK
  Then the "<index_type>" is inserted into the document
  And the user can insert multiple "<index_type>" tables successfully

Examples:
  | item_type | index_type           |
  | table     | Index of Tables      |
  | graphic   | Illustration Index   |
  | object    | Table of Objects     |

Scenario: Insert User-Defined Index
  Given multiple content items including paragraphs, graphics, tables, and objects are inserted
  When the user selects Insert, Indexes and Tables, Indexes and Tables
  And the user selects User-Defined from the Type combo box
  And the user checks options from the Create from section and clicks OK
  Then the User-Defined table is inserted into the document
  And the user can insert multiple User-Defined tables successfully
