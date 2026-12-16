# Cluster: 5
# AI: OPENAI
# Tesztesetek száma: 4

# Source: AOOTest-83_TOC-MarkText-TCField.html
Feature: Verify TC field inclusion in TOC

  Background:
    Given There are 4 ways to mark text to include in a TOC:
      - Built-in heading styles
      - Outline-level formatting
      - Custom heading styles
      - TC fields
    And Download sample file locally

  Scenario: Verify TC field entry in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-81_TOCSettings-CustomTOCStyle.html
Feature: Verify Custom TOC styles in AOO against MS Word 2003

  Background:
    Given "Download sample file locally."

  Scenario: Check and compare Custom TOC styles
    Given "Start AOO and open sample file"
    Then "Sample file was opened successfully."
    When "Check the TOC in first page, and compare it with that in MS Word 2003."
    Then "- TOC in AOO is same as that in MS Word 2003"
    When "Save it as DOC format"
    Then "Save as successfully."
    When "Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO."
    Then "Same result as corresponding steps"
    When "Reopen the new saved DOC file in MS Word 2003."
    Then "- TOC display well, same as original doc file in MS Word 2003"
    Given "Open original sample file in AOO writer"
    Then "Sample file was opened successfully."
    When "Save it as ODT format. Close and reopen the new saved ODT file in AOO."
    Then "- TOC in AOO is same as that in MS Word 2003"
    When "Repeat above steps for all sample files"
    Then "ditto"

# Source: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
Feature: Outline Level Formatting in TOC

  Background:
    Given there are 4 ways to mark text to include in a TOC:
      | method                     |
      | Built-in heading styles     |
      | Outline-level formatting    |
      | Custom heading styles       |
      | TC fields                  |
    And the focus is on Outline-level formatting

  Scenario: Verify Outline-level formatting entry in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-85_TOC-MarkText-HeadingStyles.html
Feature: Verify Table of Contents (TOC) in AOO with MS Word 2003

  Background: 
    Given the sample file is downloaded locally

  Scenario: Verify Custom heading styles in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in the first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

  Scenario: Verify Built-in heading styles in TOC
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in the first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

