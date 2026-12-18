# Cluster: 159
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 159
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-658_Default_jumping_TOC--Open_TOC_created_by_MS_Word.html
Feature: Test AOO with MS Word TOC

  Background: 
    Given a sample file created with MS Word containing a Table of Contents (TOC)

  Scenario: Open TOC created by MS Word
    When I open the sample file in AOO
    Then it should be opened correctly

  Scenario: Check TOC style
    When I check the TOC style
    Then there should be no underline for TOC items

  Scenario: Modify the structure and update it
    When I modify the structure of the TOC and update it
    Then it should update correctly

  Scenario: Save as ODT type file and reopen
    When I save the file as .ODT type and reopen it
    Then it should save and reopen correctly

