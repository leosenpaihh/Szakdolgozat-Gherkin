# Cluster: 13
# AI: OPENAI
# Tesztesetek száma: 22

Feature: OOXML (MS Word) support in AOO

  Background:
    Given I have an apache.org account to access the sample document
    And I open the sample document "MS2007FFCSW_CrossReference_Bookmark0000.docx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/cross_reference/" in MS Word 2007

  Scenario Outline: Check the display consistency between MS Word and AOO Writer
    When I open the document in AOO
    Then it can be opened successfully
    And I check the bookmark as cross reference in step 1 and step 2
    Then the display in step 2 is the same with the display in step 1
    And it displays same between MS Word and AOO Writer

  Examples:
    | Feature                                    |
    | Footnotes&Endnotes (FootnotesPosition)     |
    | Cross reference (NumberedItem)             |
    | Cross reference (heading)                   |
    | Cross reference (table)                     |
    | Cross reference (footnote)                  |
    | Cross reference (figure)                    |
    | Cross reference (equation)                  |
    | Footnotes&Endnotes (StartAt)                |
    | Footnotes&Endnotes (shape)                  |
    | Footnotes&Endnotes (section)                |
    | Footnotes&Endnotes (PageBreak)              |
    | Footnotes&Endnotes (chart)                  |
    | Cross reference (bookmark)                   |
    | Footnotes&Endnotes (column)                 |
    | Footnotes&Endnotes (CustomMark)             |
    | Footnotes&Endnotes (EndnotesPosition)       |
    | Footnotes&Endnotes (graphic)                |
    | Cross reference (endnote)                   |
    | Footnotes&Endnotes (numbering)              |
    | Footnotes&Endnotes (table)                  |
    | Footnotes&Endnotes (NumberFormat)           |
    | Bookmark (Show or Not Show)                 |