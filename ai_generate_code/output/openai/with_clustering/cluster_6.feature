# Cluster: 6
# AI: OPENAI
# Tesztesetek száma: 29

Feature: OOXML (MS PowerPoint) Animation Effect Support in AOO

  Background: 
    Given a valid apache.org account to access sample documents

  Scenario Outline: Validate animation effect support
    When I open the sample document "<sample_document>" in MS PowerPoint 2007
    And I play it by using the main menu (or press F5)
    Then I see the animation effect (see attached screenshot: "<screenshot>")
    When I open it in AOO
    Then it can be opened successfully
    When I play it by using the main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | sample_document                                                      | screenshot                                            |
      | FFCMS2007FFCSD_Animation_Desaturate0010.pptx                      | FFCMS2007FFCSD_Animation_Desaturate0010.png        |
      | FFCMS2007FFCSD_Animation_Darken0010.pptx                          | FFCMS2007FFCSD_Animation_Darken0010.png            |
      | FFCMS2007FFCSD_Animation_Lighten0010.pptx                         | FFCMS2007FFCSD_Animation_Lighten0010.avi           |
      | FFCMS2007FFCSD_Animation_FlashBulb0010.pptx                       | FFCMS2007FFCSD_Animation_FlashBulb0010.avi         |
      | FFCMS2007FFCSD_Animation_Blast0010.pptx                           | FFCMS2007FFCSD_Animation_Blast0010.png             |
      | FFCMS2007FFCSD_Animation_Blink0010.pptx                           | FFCMS2007FFCSD_Animation_Blink0010.avi             |
      | FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx              | FFCMS2007FFCSD_Animation_ComplementaryColor0010.png |
      | FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx                 | FFCMS2007FFCSD_Animation_ChangeFillColor0010.png   |
      | FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx                 | FFCMS2007FFCSD_Animation_ChangeLineColor0020.avi   |
      | FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx                | FFCMS2007FFCSD_Animation_ContrastingColor0010.png   |
      | FFCMS2007FFCSD_Animation_Teeter0010.pptx                          | FFCMS2007FFCSD_Animation_Teeter0010.avi            |
      | FFCMS2007FFCSD_Animation_70.pptx                                   | FFCMS2007FFCSD_Animation_70.avi                     |
      | FFCMS2007FFCSD_Animation_75.pptx                                   | FFCMS2007FFCSD_Animation_75.png                     |
      | FFCMS2007FFCSD_Animation_65.pptx                                   | FFCMS2007FFCSD_Animation_65.png                     |
      | FFCMS2007FFCSD_Animation_35.pptx                                   | FFCMS2007FFCSD_Animation_35.png                     |
      | FFCMS2007FFCSD_Animation_25.pptx                                   | FFCMS2007FFCSD_Animation_25.jpg                     |
      | FFCMS2007FFCSD_Animation_Flicker0010.pptx                          | FFCMS2007FFCSD_Animation_Flicker0010.png            |
      | FFCMS2007FFCSD_Animation_Fold0010.pptx                             | FFCMS2007FFCSD_Animation_Fold0010.avi               |
      | FFCMS2007FFCSD_Animation_30.pptx                                   | FFCMS2007FFCSD_Animation_30.png                     |
      | FFCMS2007FFCSD_Animation_10.pptx                                   | FFCMS2007FFCSD_Animation_10.png                     |
      | FFCMS2007FFCSD_Animation_40.pptx                                   | FFCMS2007FFCSD_Animation_40.png                     |
      | FFCMS2007FFCSD_Animation_45.pptx                                   | FFCMS2007FFCSD_Animation_45.png                     |
      | FFCMS2007FFCSD_Animation_15.pptx                                   | FFCMS2007FFCSD_Animation_15.png                     |
      | FFCMS2007FFCSD_Animation_20.pptx                                   | FFCMS2007FFCSD_Animation_20.jpg                     |
      | FFCMS2007FFCSD_Animation_55.pptx                                   | FFCMS2007FFCSD_Animation_55.png                     |
      | FFCMS2007FFCSD_Animation_60.pptx                                   | FFCMS2007FFCSD_Animation_60.png                     |
      | FFCMS2007FFCSD_Animation_50.pptx                                   | FFCMS2007FFCSD_Animation_50.png                     |