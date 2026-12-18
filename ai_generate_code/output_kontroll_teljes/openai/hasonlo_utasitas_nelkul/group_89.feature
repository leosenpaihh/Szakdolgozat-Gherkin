# Csoport: 89
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-1935_Animation-Extrance-Appear_Effect.html
# Teszt: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
# Teszt: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html
# Teszt: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html
# Teszt: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
# Teszt: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
# Teszt: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
# Teszt: AOOTest-1998_Animation-Extrance-Float_Effect.html
# Teszt: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
# Teszt: AOOTest-1996_Animation-Extrance-Flash_Once_Effect.html
# Teszt: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
# Teszt: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html
# Teszt: AOOTest-1997_Animation-Extrance-Flip_Effect.html
# Teszt: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
# Teszt: AOOTest-1960_Animation-Extrance-Compress_Effect.html
# Teszt: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
# Teszt: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html
# Teszt: AOOTest-1978_Animation-Extrance-Credits_Effect.html
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
# Teszt: AOOTest-1988_Input_Data_In_Table.html
# Teszt: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
# Teszt: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html

Feature: Check OOXML(MS PowerPoint) support with animation effect features in AOO

  Background: 
    Given I have an apache.org account to get sample document

  Scenario: Random Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_90.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_90.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Appear Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Appear0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Appear0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
    
  Scenario: Center Revolve Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_CenterRevolve0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Boomerang Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Boomerang0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Boomerang0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Bounce Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Bounce0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Bounce0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape In Direction Box Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Box0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Box0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape Out Direction Box Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Box0020.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Box0020.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Checkerboard Across Direction Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Checkerboard0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Checkerboard0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Expand Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Expand0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Expand0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape In Direction Circle Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Circle0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Circle0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Bottom-Right Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0060.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0060.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Bottom-Left Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0050.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0050.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Top Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0040.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0040.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Right Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0030.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0030.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Left Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0020.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0020.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fly In From Bottom Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fly0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Float Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Float0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Float0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape Out Direction Circle Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Circle0020.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Circle0020.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Flash Once Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_FlashOnce0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_FlashOnce0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Zoom Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_FadedZoom0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_FadedZoom0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Swivel Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_FadedSwivel0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Fade Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Fade0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Fade0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Flip Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Flip0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Flip0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape Out Direction Diamond Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Diamond0020.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Diamond0020.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Ease In Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_EaseIn0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_EaseIn0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Compress Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Compress0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Compress0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Crawl From Left Direction Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Crawl0020.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Crawl0020.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Crawl From Right Direction Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Crawl0030.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Crawl0030.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Credits Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Credits0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Credits0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Color Typewriter Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_ColorTypewriter0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Shape In Direction Diamond Shape Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Diamond0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Diamond0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Input Data In Table
    When I open the sample document "FFCMS2007FFCSD_Animation_Diamond0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Diamond0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Dissolve In Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Dissolve0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Dissolve0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Curve Up Entrance Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_CurveUp0010.pptx" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_CurveUp0010.avi"
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress
