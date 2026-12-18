# Csoport: 11
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify Built-in TOC Styles

  Background:
    Given a sample file is provided

  Scenario: Verify Fancy Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify Modern Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify Formal Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify From Template Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify Simple Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify Classic Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update

  Scenario: Verify Distinctive Style
    Given It is to verify Built-in TOC styles have same looking with that in MS Word 2003
    When I check the TOC in first page
    Then the TOC in AOO is same with that in MS Word 2003
    And the jump function works well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content
    When I update the TOC
    Then the TOC after update is same as before update
