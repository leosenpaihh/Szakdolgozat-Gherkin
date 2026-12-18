# Csoport: 42
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html
# Teszt: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html

Feature: OOXML Support Testing

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with feature <Feature> in AOO
    Given I open the sample document <Document> in <Application>
    Then it can be opened successfully
    When I <Action>
    Then <Result>

  Examples:
    | Feature                                              | Document                                               | Application         | Action                                                                                                     | Result                                                           |
    | Footnotes & Endnotes (table)                        | MS2007FFCSW_CrossReference_Bookmark0000.docx       | MS Word 2007       | check the bookmark as cross reference in step 1 and step 2, to see display in step 2 is the same with display in step 1 | it displays same between MS Word and AOO Writer                 |
    | Bold Reveal Basic Emphasis Animation Effect         | FFCMS2007FFCSD_Animation_65.pptx                     | MS PowerPoint 2007 | play it by main menu (or press F5)                                                                             | it displays same between MS PowerPoint and AOO Impress          |
