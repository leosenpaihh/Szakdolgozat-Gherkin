# Csoport: 37
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: AOO Test Cases

  Background:
    Given I have an apache.org account
    And I have access to the sample documents

  Scenario: Check OOXML(MS PowerPoint) support with Random Entrance Animation Effect
    Given I open the sample document "FFCMS2007FFCSD_Animation_90.pptx" in MS PowerPoint 2007
    When I play the document by main menu or press F5
    Then I should see the animation effect as shown in the attached screenshot "FFCMS2007FFCSD_Animation_90.avi"
    Given I open the document in AOO
    Then it should be opened successfully
    When I play it by main menu or press F5
    Then it should display the same as in MS PowerPoint

  Scenario: Verify Built-in TOC styles have the same appearance as in MS Word 2003
    Given I have access to the sample file "http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6"
    When I check the TOC in the first page
    Then it should be the same as in MS Word 2003
    And the jump function should work well, allowing Ctrl+Click on TOC entry to jump to corresponding main content
    When I update the TOC
    Then the TOC after update should be the same as before update
