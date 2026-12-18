# Csoport: 0
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html

Feature: TOC Mark Text and Heading Styles Validation

  Background:
    Given I have a sample file to test

  Scenario: Validate Custom and Built-in Heading Styles in TOC
    When I start AOO and open the sample file
    Then the sample file should be opened successfully
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save the document as DOC format
    Then it should save successfully
    When I close the new saved DOC file
    And I repeat step 1 and 2 for the new saved DOC file in AOO
    Then the results should be the same as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I repeat the above steps for other attached sample files
    Then the results should be the same

Feature: Convert Table to Text in Text Document

  Background:
    Given I have a writer document open

  Scenario: Convert a table to text
    When I create a table and input some data in it
    When I select menu Table -> Convert -> Table to Text...
    Then the Convert Table to Text dialog should pop up
    When I choose an option for separating text and click OK
    Then the table should be converted to text successfully
