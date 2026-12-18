# Cluster: 164
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 164
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-72_TOCSettings.html
Feature: Verify TOC with different settings has same looking as in MS Word 2003 when opened in AOO

Scenario: Loading TOC from MS Word 2003 into AOO
  Given the sample file is downloaded locally
  When Start AOO and open sample file TOCSettings-1.doc
  Then Sample file was opened successfully
  When Check the TOC in first page and compare it with that in MS Word 2003
  Then TOC in AOO is same as that in MS Word 2003

Scenario: Export TOC to DOC format
  Given the sample file TOCSettings-1.doc is opened in AOO
  When Save it as DOC format
  Then Save as successfully
  When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
  Then Same result as corresponding steps
  When Reopen the new saved DOC file in MS Word 2003
  Then TOC display well same as original doc file in MS Word 2003

Scenario: Export TOC to ODT format
  Given Open original sample file TOCSettings-1.doc in AOO writer
  Then Sample file was opened successfully
  When Save it as ODT format and close and reopen the new saved ODT file in AOO
  Then TOC in AOO is same as that in MS Word 2003

Scenario: Repeat for additional sample files
  Given the sample files with different TOC settings in MS Word 2003 including show page numbers right align page numbers tab leader and use hyperlinks instead of page number
  When Repeat step 1 to 7 for the following sample files
  Then ditto

