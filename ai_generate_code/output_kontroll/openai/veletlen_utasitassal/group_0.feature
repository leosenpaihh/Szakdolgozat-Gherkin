# Csoport: 0
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html

Feature: TOC Management and Table Conversion in AOO

  Background:
    Given A sample file is provided

  Scenario Outline: Verify TOC entries against MS Word 2003
    When Start AOO and open the sample file
    Then the sample file was opened successfully
    When Check the TOC in the first page, and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When Save it as DOC format
    Then save as successfully
    When Close the new saved DOC file
    And Repeat step 1 and 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When Open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

  Scenario: Convert table to text in a text document
    When New a writer, create a table and input some data in it
    Then
    When Select menu Table -> Convert -> Table to Text...
    Then Convert Table to Text dialog pops up
    When Choose an option for separate text, OK
    Then Convert Table to Text Successfully
