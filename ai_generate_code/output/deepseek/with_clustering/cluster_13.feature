# Cluster: 13
# AI: DEEPSEEK
# Tesztesetek száma: 22

Feature: OOXML MS Word support in AOO

  Scenario Outline: Verify feature support by opening sample document in AOO
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
    When the same document is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross reference displays the same between MS Word and AOO Writer

    Examples:
      | feature |
      | Footnotes&Endnotes (FootnotesPosition) |
      | Cross reference (NumberedItem) |
      | Cross reference (heading) |
      | Cross reference (table) |
      | Cross reference (footnote) |
      | Cross reference (figure) |
      | Cross reference (equation) |
      | Footnotes&Endnotes (StartAt) |
      | Footnotes&Endnotes (shape) |
      | Footnotes&Endnotes (section) |
      | Footnotes&Endnotes (PageBreak) |
      | Footnotes&Endnotes (chart) |
      | Cross reference (bookmark) |
      | Footnotes&Endnotes (column) |
      | Footnotes&Endnotes (CustomMark) |
      | Footnotes&Endnotes (EndnotesPosition) |
      | Footnotes&Endnotes (graphic) |
      | Cross reference (endnote) |
      | Footnotes&Endnotes (numbering) |
      | Footnotes&Endnotes (table) |
      | Footnotes&Endnotes (NumberFormat) |

  Scenario: Verify bookmark show or not show support
    Given the sample document MS2007FFCSW_Bookmark_Bookmark0000.docx from svn is opened in MS Word 2007
    And the bookmark indicators are displayed
    When the same document is opened in AOO
    Then it can be opened successfully
    And the bookmarks display the same between MS Word and AOO Writer