# Cluster: 11
# AI: GEMINI
# Tesztesetek száma: 7

# Source: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
Feature: Verify Built-in TOC styles look consistent with MS Word 2003

  Background:
    Given a sample file is downloaded from "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5"
    And the document uses the Fancy style for the Table of Contents

  Scenario: Verify TOC appearance and functionality
    When I check the TOC on the first page
    Then the TOC appearance should match the MS Word 2003 reference screenshot
    And Ctrl+Click on a TOC entry should jump to the corresponding main content

  Scenario: Verify TOC update behavior
    When I perform an Update TOC action
    Then the TOC after update should remain the same as before the update

# Source: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
Feature: Verify Built-in TOC Modern style consistency with MS Word 2003

  Scenario: Verify Built-in TOC Modern style functionality
    Given a sample file is downloaded from "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8"
    When the TOC in the first page is checked
    Then the TOC should look the same as the MS Word 2003 version
    And the jump function should work by performing Ctrl+Click on the TOC entry
    And the TOC should correctly jump to the corresponding main content

  Scenario: Verify TOC remains consistent after update
    Given the TOC is present in the document
    When the TOC is updated
    Then the TOC after update should be the same as before update

# Source: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
Feature: Verify Built-in TOC styles Formal look

Background:
Given the user has opened the sample file "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6"

Scenario: Verify Formal TOC style consistency and functionality
When the user checks the TOC on the first page
Then the TOC style should match the MS Word 2003 Formal style
And the TOC appearance should match the reference screenshot
And the jump function should work correctly by using Ctrl+Click on a TOC entry to navigate to the corresponding content

Scenario: Verify TOC update functionality
When the user performs an Update TOC operation
Then the TOC after update should be the same as before the update

# Source: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
Feature: AOOTest-67 TOC Settings Built-in Format From Template

  Scenario: Verify Built-in TOC styles from template match MS Word 2003
    Given a sample file from "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7"
    When I check the TOC in the first page
    Then the TOC appearance should match the MS Word 2003 screenshot
    And the jump function should work correctly by Ctrl+Clicking on a TOC entry to navigate to the corresponding content
    When I update the TOC
    Then the TOC after update should be the same as it was before the update

# Source: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
Feature: Verify Built-in TOC Simple style compatibility with MS Word 2003

Background:
Given the sample file is downloaded from http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9

Scenario: Verify Built-in TOC Simple style rendering and functionality
Given the document AOOTest-71_TOCSettings-BuiltInFormat-Simple.html is opened
When I inspect the TOC on the first page
Then the TOC style should match the MS Word 2003 reference screenshot
And the Ctrl+Click jump function on TOC entries should navigate to the corresponding content

Scenario: Verify TOC update behavior
Given the document AOOTest-71_TOCSettings-BuiltInFormat-Simple.html is opened
When I update the TOC
Then the TOC after update should be identical to the TOC before update

# Source: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
Feature: Built-in TOC Settings - Classic Format

Scenario: Verify Built-in Classic TOC style matches MS Word 2003
Given the document contains a Table of Contents using the Classic built-in style
When I compare the TOC appearance in the first page with the reference MS Word 2003 screenshot
Then the AOO TOC appearance should match the MS Word 2003 screenshot
And the jump function should work correctly by using Ctrl+Click on a TOC entry to navigate to the corresponding content

Scenario: Verify TOC integrity after update
Given the document contains a Table of Contents using the Classic built-in style
When I perform an update on the TOC
Then the TOC after update should be the same as before the update

# Source: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
Feature: Verify Built-in TOC styles for Distinctive format in AOO

  Scenario: Verify Distinctive TOC style consistency and functionality
    Given the sample file is downloaded from "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4"
    When the TOC on the first page is opened
    Then the TOC style should match the MS Word 2003 Distinctive style
    And Ctrl+Click on a TOC entry should jump to the corresponding main content
    When the TOC is updated
    Then the TOC after update should be the same as before update

