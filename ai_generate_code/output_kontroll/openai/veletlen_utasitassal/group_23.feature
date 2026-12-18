# Csoport: 23
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
# Teszt: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-83_TOC-MarkText-TCField.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html

Feature: OOXML Support and Text Effects in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Check OOXML support with animation effects
    Given I open the sample document "<sample_document>" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect "<animation_effect>"
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | sample_document                                             | animation_effect                                               |
      | FFCMS2007FFCSD_Animation_15.pptx                          | see attached screenshot: FFCMS2007FFCSD_Animation_15.png   |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx       | see attached screenshot: FFCMS2007FFCSD_Animation_ChangeFillColor0010.png |

  Scenario Outline: Test pure text effects
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    And I input some text and set emphasis effect as "<emphasis_effect>"
    Then the setting is successful
    And I repeat setting for 8 times with emphasis effects "<emphasis_effects>"
    Then the setting is successful
    When I save to "<format>" and close
    Then I reopen to check the emphasis effect
    Then it matches the setting from previous steps
    And I close AOO

    Examples:
      | emphasis_effect        | emphasis_effects                                                        | format |
      | ACCENT_ABOVE          | ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE                | odt    |
      |                      |                                                                 | doc    |

  Scenario Outline: Test pure text shadow effect
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    And I input some text and set shadow
    Then the setting is successful
    When I save to "<format>" and close
    Then I reopen to check the shadow setting
    Then it matches the setting from previous steps
    And I close AOO

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario: Check TC field in TOC
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is same as that in MS Word 2003
    When I save it as DOC format
    Then it saves successfully
    When I close the new saved DOC file
    And I repeat opening, checking TOC for the new saved DOC file in AOO
    Then I get the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format and close
    And I reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003

  Scenario Outline: Test pure text relief effect
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    And I input some text and set relief effect
    Then the setting is successful
    When I save to "<format>" and close
    Then I reopen to check the pure text relief effect
    Then it matches the setting from previous steps
    And I close AOO

    Examples:
      | format |
      | odt    |
      | doc    |
