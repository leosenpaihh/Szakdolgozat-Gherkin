# Csoport: 56
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html

Feature: Table and Animation Functionality Testing

Scenario Outline: Verify table border spacing to content after file format conversion
  Given I have a new writer document
  And I insert a table and set all cell border spacing to content
  When I save the document as "<format>" and close it
  And I reopen the document
  Then the table cell border spacing should match the original setting

  Examples:
    | format |
    | odt    |
    | doc    |

Scenario: Verify Crawl From Right entrance animation effect in OOXML files
  Given I have a sample PowerPoint document with Crawl From Right animation
  When I open the document in AOO
  Then it should open successfully
  And the animation effect should be identical to the one in MS PowerPoint when played
