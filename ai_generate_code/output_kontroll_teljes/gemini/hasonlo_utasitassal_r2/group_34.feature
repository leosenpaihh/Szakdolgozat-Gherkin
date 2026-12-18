# Csoport: 34
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-668_TOC_-_Type_-_Index_of_Tables.html
# Teszt: AOOTest-667_TOC_-_Type_-_Illustration_Index.html
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-670_TOC_-_Type_-_Table_of_Objects.html

Feature: Manage Indexes and Tables in Text Documents

  Background:
    Given a new text document is created

  Scenario Outline: Insert Index and Table types
    Given multiple <element_type> items are inserted with distinct names and captions
    When I navigate to Insert and select Indexes and Tables
    And I set the title and select <index_type> from the Type combo box
    And I configure the creation options and confirm
    Then the <index_type> is inserted into the document
    And I can insert additional <index_type> entries successfully

    Examples:
      | element_type | index_type           |
      | table        | Index of Tables      |
      | graphic      | Illustration Index   |
      | object       | Table of Objects     |

  Scenario: Insert User-Defined Index
    Given some paragraphs, graphics, tables, and objects are inserted
    When I navigate to Insert and select Indexes and Tables
    And I select User-Defined from the Type combo box
    And I check the options in the Create from section and confirm
    Then a User-Defined table is inserted into the document
    And I can insert additional User-Defined tables successfully
