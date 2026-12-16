# Cluster: 11
# AI: OPENAI
# Tesztesetek száma: 7

# Source: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
Feature: Verify Built-in TOC Styles

  Background:
    Given a sample file available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5"

  Scenario: Check Fancy TOC style
    Given I have the TOC in the first page
    When I compare it with the TOC in MS Word 2003
    Then the TOC in AOO should look the same as that in MS Word 2003
    And the jump function should work well
    And Ctrl+Click on TOC entry should jump to corresponding main content

  Scenario: Update TOC
    Given I have updated the TOC
    Then the TOC after update should be the same as before update

# Source: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
Feature: Verify Built-in TOC styles in Modern Format

  Background:
    Given a sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8"

  Scenario: Check TOC styles against MS Word 2003
    Given the TOC is displayed on the first page
    When I compare the TOC with the TOC in MS Word 2003
    Then the TOC in AOO should look the same as that in MS Word 2003
    And the jump function should work well
    And Ctrl+Click on a TOC entry should jump to the corresponding main content

  Scenario: Update TOC
    Given the TOC is updated
    Then the TOC after update should be the same as before the update

# Source: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
Feature: Verify Built-in TOC styles

  Background:
    Given a sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6"

  Scenario: Compare Built-in TOC styles with MS Word 2003
    When I check the TOC on the first page
    Then the TOC in AOO should look the same as that in MS Word 2003
    And the jump function should work correctly, allowing Ctrl+Click on TOC entries to jump to the corresponding main content
    When I update the TOC
    Then the TOC after update should be the same as before the update

# Source: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
Feature: Verify Built-in TOC Styles

  Background:
    Given a sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7"

  Scenario: Compare Built-in TOC styles with MS Word 2003
    Given I check the TOC in the first page
    When I compare it with the TOC in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work well
    And Ctrl+Click on a TOC entry should jump to the corresponding main content

  Scenario: Update TOC
    Given I update the TOC
    Then the TOC after update should be the same as before update

# Source: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
Feature: Verify Built-in TOC styles

  Background:
    Given a sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9"

  Scenario: Check TOC appearance
    Given the TOC is generated in the document
    When I compare the TOC with the one in MS Word 2003
    Then the TOC in AOO should look the same as that in MS Word 2003
    And the jump function should work correctly when Ctrl+Click on TOC entry

  Scenario: Update TOC
    Given the TOC has been updated
    Then the TOC after update should be the same as before update

# Source: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
Feature: Verify Built-in TOC styles in AOO match MS Word 2003 Classic style

Background:
  Given the user is on the document with Built-in TOC styles

Scenario: Compare TOC with MS Word 2003
  When the user checks the TOC on the first page
  Then the TOC in AOO should look the same as in MS Word 2003
  And the jump function should work well 
  And Ctrl+Click on TOC entry should jump to corresponding main content

Scenario: Update TOC
  When the user updates the TOC
  Then the TOC after update should be the same as before the update

# Source: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
Feature: Verify Built-in TOC styles have same appearance as MS Word 2003

Background:
  Given a sample file is available at "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4"

Scenario: Check the TOC appearance in AOO against MS Word 2003
  When I check the TOC on the first page
  Then the TOC in AOO should look the same as that in MS Word 2003
  And the jump function should work well, enabling Ctrl+Click on TOC entry to jump to corresponding main content

Scenario: Update TOC
  When I update the TOC
  Then the TOC after update should be the same as before the update

