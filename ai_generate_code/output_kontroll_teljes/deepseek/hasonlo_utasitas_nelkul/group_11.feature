# Csoport: 11
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: TOC Settings Built-in Format Verification

  Scenario: Verify Fancy TOC style matches MS Word 2003
    Given a document with a Fancy style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Modern TOC style matches MS Word 2003
    Given a document with a Modern style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Formal TOC style matches MS Word 2003
    Given a document with a Formal style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify From Template TOC style matches MS Word 2003
    Given a document with a From Template style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Simple TOC style matches MS Word 2003
    Given a document with a Simple style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Classic TOC style matches MS Word 2003
    Given a document with a Classic style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Distinctive TOC style matches MS Word 2003
    Given a document with a Distinctive style TOC is opened
    When the TOC in the first page is checked and compared with MS Word 2003
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update
