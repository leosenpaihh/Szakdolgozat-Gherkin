# Csoport: 67
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html

Feature: Document and Presentation Functionality

  Scenario: Create Table of Contents from Index Marks
    Given a new text document
    And 3 paragraphs are created
    And entries for paragraphs are added via Insert Indexes and Tables Entries at a specific level
    When I open the Indexes and Tables dialog
    And I uncheck Index marks and click OK
    Then the TOC is inserted without the paragraphs
    When I edit the TOC to open the Indexes and Tables dialog
    And I check Index marks and click OK
    Then the TOC is inserted including the paragraphs

  Scenario: Verify Fly In From Bottom-Right Entrance Animation
    Given a sample presentation file FFCMS2007FFCSD_Animation_Fly0060.pptx is opened in Apache OpenOffice
    Then the file opens successfully
    When I play the presentation using the main menu
    Then the animation effect matches the behavior in MS PowerPoint 2007
