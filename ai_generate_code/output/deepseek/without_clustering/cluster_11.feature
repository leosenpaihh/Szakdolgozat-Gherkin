# Cluster: 11
# AI: DEEPSEEK
# Tesztesetek száma: 7

# Source: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
Feature: TOC Settings Built-In Format Fancy

Scenario: Compare Built-in Fancy TOC style with MS Word 2003
Given the sample file is loaded
When the TOC in the first page is checked and compared with that in MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
And the jump function works well so that Ctrl+Click on a TOC entry jumps to the corresponding main content

Scenario: Update TOC with Built-in Fancy style
Given the sample file is loaded
When the TOC is updated
Then the TOC after update is the same as before update

# Source: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
Feature: TOC Settings Built-In Format Modern

  Scenario: Verify TOC with Modern built-in format matches MS Word 2003
    Given the document "AOOTest-66_TOCSettings-BuiltInFormat-Modern.html" is open
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well so that Ctrl+Click on TOC entry jumps to corresponding main content

  Scenario: Update TOC with Modern built-in format
    Given the document "AOOTest-66_TOCSettings-BuiltInFormat-Modern.html" is open
    When I update the TOC
    Then the TOC after update is same as before update

# Source: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
Feature: Built-in TOC style Formal matches MS Word 2003

Scenario: Verify Formal TOC style appearance and jump functionality
Given the document "AOOTest-68_TOCSettings-BuiltInFormat-Formal.html" is open
When I check the TOC on the first page and compare it with the TOC in MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
And Ctrl+Click on a TOC entry jumps to the corresponding main content

Scenario: Update TOC preserves Formal style appearance
Given the document "AOOTest-68_TOCSettings-BuiltInFormat-Formal.html" is open
When I update the TOC
Then the TOC after update is the same as before update

# Source: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
Feature: TOC Settings Built-In Format From Template

  Scenario: Verify TOC built-in format from template matches MS Word 2003
    Given the sample file is opened in the application
    When the TOC on the first page is checked
    Then the TOC in the application should be the same as in MS Word 2003
    And the jump function should work well
    And Ctrl+Click on a TOC entry should jump to the corresponding main content

  Scenario: Update TOC
    Given the sample file is opened in the application
    When the TOC is updated
    Then the TOC after update should be the same as before update

# Source: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
Feature: Built-in TOC Simple Style verification

Scenario: Verify TOC display and navigation with Simple built-in style
Given a document is opened with a table of contents using the Simple built-in style
When the TOC on the first page is compared with the TOC in MS Word 2003
Then the TOC in AOO is the same as that in MS Word 2003
And Ctrl+Click on a TOC entry jumps to the corresponding main content
When the TOC is updated
Then the TOC after update is the same as before update

# Source: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
Feature: TOC Settings Built-In Format Classic

Scenario: Verify Classic built-in TOC style matches MS Word 2003
Given a document with a Table of Contents using the Classic built-in format
When I check the TOC on the first page
Then the TOC in AOO should be the same as that in MS Word 2003
And Ctrl+Click on a TOC entry should jump to the corresponding main content

Scenario: Update TOC preserves Classic format
Given a document with a Table of Contents using the Classic built-in format
When I update the TOC
Then the TOC after update should be the same as before update

# Source: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
Feature: TOC Settings - Built-in Format - Distinctive

Background:
  Given the sample document with a table of contents using the Defined TOC style "Distinctive" is opened

Scenario: Verify Distinctive TOC style matches MS Word 2003
  When the TOC on the first page is checked and compared with that in MS Word 2003
  Then the TOC in AOO is same with that in MS Word 2003
  And the jump function works well such that Ctrl+Click on a TOC entry jumps to the corresponding main content

Scenario: Update TOC preserves Distinctive style
  When the TOC is updated
  Then the TOC after update is same as before update

