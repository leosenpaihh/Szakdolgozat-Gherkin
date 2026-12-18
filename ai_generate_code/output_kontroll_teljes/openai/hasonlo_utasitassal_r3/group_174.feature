# Csoport: 174
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-1867_Comments_bullet.html
# Teszt: AOOTest-1868_Comments_font_effect.html
# Teszt: AOOTest-1869_Comments_font_position.html
# Teszt: AOOTest-1887_Comments_font_size.html
# Teszt: AOOTest-1870_Comments_font_style.html
# Teszt: AOOTest-1871_Comments_WordArt.html
# Teszt: AOOTest-1895_Comments_numbering.html

Feature: Check OOXML (MS Word) support with Comments feature in AOO

  Background: 
    Given Need apache.org account to get sample document

  Scenario Outline: Verify Comments feature display consistency between MS Word and AOO
    When I open the sample document "<sample_document>" in MS Word 2007
    And I open it in AOO
    Then it can be opened successfully
    And I check the "<check_type>" in comments from step 1 and step 2
    Then it displays same between MS Word and AOO Writer

  Examples:
    | sample_document                                                  | check_type          |
    | FFCMS2007FFCSW_Comment_bullets0000.docx                        | bullet text         |
    | FFCMS2007FFCSW_Comment_fontposition0000.docx                   | font position       |
    | FFCMS2007FFCSW_Comment_fontposition0001.docx                   | font position       |
    | FFCMS2007FFCSW_Comment_fontsize0000.docx                       | font size           |
    | FFCMS2007FFCSW_Comment_fontstyle0000.docx                      | font style          |
    | FFCMS2007FFCSW_Comment_forartword0000.docx                     | WordArt text        |
    | FFCMS2007FFCSW_Comment_numbering0000.docx                      | bullet text         |
