# Cluster: 34
# AI: DEEPSEEK
# Tesztesetek száma: 4

Feature: Indexes and Tables creation

  Background:
    Given a new text document is open

  Scenario Outline: Insert <indexType> index with title
    Given a <objectType> named "<objectName>" with caption "<caption>" is inserted
    And several additional <objectType>s are inserted with different names and captions
    When the user opens Insert > Indexes and Tables > Indexes and Tables dialog on the Index/Table tab
    And enters a title and selects "<indexType>" from the Type combo box
    Then the Create from section is updated accordingly
    When the user selects References from Display and confirms with OK
    Then an "<indexType>" index is inserted

    Examples:
      | indexType            | objectType | objectName | caption  |
      | Index of Tables      | table      | tb1        | c_tb1    |
      | Illustration Index   | graphic    | pic1       | c_pic1   |
      | Table of Objects     | object     | ob1        | c_ob1    |

  Scenario: Insert another Index of Tables
    Given an Index of Tables has been inserted
    When the user repeats the insert Index of Tables steps
    Then another Index of Tables is inserted

  Scenario: Insert another Illustration Index
    Given an Illustration Index has been inserted
    When the user repeats the insert Illustration Index steps
    Then another Illustration Index is inserted

  Scenario: Insert another Table of Objects
    Given a Table of Objects has been inserted
    When the user repeats the insert Table of Objects steps
    Then another Table of Objects is inserted

  Scenario: Insert User-Defined index
    Given some paragraphs, graphics, tables, objects, and shapes are inserted in the document
    When the user opens Create > Reference > Indexes and Tables dialog on the Index/Table tab
    And enters a title and selects "User-Defined" from the Type combo box
    Then the Create from section is updated accordingly
    When the user checks some options from the Create from section and confirms with OK
    Then a User-Defined table is inserted

  Scenario: Insert another User-Defined table
    Given a User-Defined table has been inserted
    When the user repeats the insert User-Defined table steps
    Then another User-Defined table is inserted