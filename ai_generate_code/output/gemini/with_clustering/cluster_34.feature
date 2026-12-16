# Cluster: 34
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Insert Indexes and Tables

  Background:
    Given a new text document is created

  Scenario Outline: Insert various types of Indexes and Tables
    Given a document contains multiple <content_type> with names and captions
    When I select Insert, Indexes and Tables, Indexes and Tables
    And I enter a title and select <index_type> from the Type combo box
    And I configure the index settings and click OK
    Then an <index_type> is inserted into the document
    And I repeat the insertion steps to add more instances of <index_type>

    Examples:
      | content_type | index_type           |
      | tables       | Index of Tables      |
      | graphics     | Illustration Index   |
      | objects      | Table of Objects     |

  Scenario: Insert User-Defined Index
    Given a document contains paragraphs, graphics, tables, and objects
    When I select Create, Reference, Indexes and Tables
    And I select User-Defined from the Type combo box
    And I check options from the Create from section and click OK
    Then a User-Defined table is inserted
    And I repeat the insertion steps to add another User-Defined table