# Cluster: 11
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 7

Feature: Cluster 11

# Source: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
    Scenario: AOOTest-69 TOCSettings-BuiltInFormat-Fancy
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
    Scenario: AOOTest-66 TOCSettings-BuiltInFormat-Modern
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
    Scenario: AOOTest-68 TOCSettings-BuiltInFormat-Formal
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
    Scenario: AOOTest-67 TOCSettings-BuiltInFormat-FromTemplate
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
    Scenario: AOOTest-71 TOCSettings-BuiltInFormat-Simple
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
    Scenario: AOOTest-63 TOCSettings-BuiltInFormat-Classic
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.

# Source: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
    Scenario: AOOTest-70 TOCSettings-BuiltInFormat-Distinctive
        Given Check the TOC in first page, and compare it with that in MS Word 2003. Screenshot of TOC in MS Word 2003 is just copied behind the real TOC.
        Then the TOC in AOO is same with that in MS Word 2003. the jump function work well, that is to say, Ctrl+Click on TOC entry can jump to corresponding main content.
        When Update TOC
        Then TOC after update is same as before update.
