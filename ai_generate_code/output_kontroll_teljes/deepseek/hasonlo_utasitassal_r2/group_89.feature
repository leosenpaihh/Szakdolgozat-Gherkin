# Csoport: 89
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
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

Feature: OOXML MS PowerPoint Entrance Animation Effects Support in AOO

  Scenario Outline: Verify entrance animation effects from MS PowerPoint 2007 in AOO Impress
    Given a sample document "<document>" requiring an apache.org account
    When the document is opened in MS PowerPoint 2007 and played via main menu or F5 to observe the "<effect>" animation effect
    And the document is opened in AOO
    Then it can be opened successfully
    And when played via main menu or F5 it displays the same between MS PowerPoint and AOO Impress

    Examples:
      | document | effect |
      | FFCMS2007FFCSD_Animation_90.pptx | Random Entrance Animation |
      | FFCMS2007FFCSD_Animation_Appear0010.pptx | Appear |
      | FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx | Center Revolve |
      | FFCMS2007FFCSD_Animation_Boomerang0010.pptx | Boomerang |
      | FFCMS2007FFCSD_Animation_Bounce0010.pptx | Bounce |
      | FFCMS2007FFCSD_Animation_Box0010.pptx | Shape In Direction Box |
      | FFCMS2007FFCSD_Animation_Box0020.pptx | Shape Out Direction Box |
      | FFCMS2007FFCSD_Animation_Checkerboard0010.pptx | Checkerboard Across Direction |
      | FFCMS2007FFCSD_Animation_Expand0010.pptx | Expand |
      | FFCMS2007FFCSD_Animation_Circle0010.pptx | Shape In Direction Circle |
      | FFCMS2007FFCSD_Animation_Fly0060.pptx | Fly In From Bottom-Right |
      | FFCMS2007FFCSD_Animation_Fly0050.pptx | Fly In From Bottom-Left |
      | FFCMS2007FFCSD_Animation_Fly0040.pptx | Fly In From Top |
      | FFCMS2007FFCSD_Animation_Fly0030.pptx | Fly In From Right |
      | FFCMS2007FFCSD_Animation_Fly0020.pptx | Fly In From Left |
      | FFCMS2007FFCSD_Animation_Fly0010.pptx | Fly In From Bottom |
      | FFCMS2007FFCSD_Animation_Float0010.pptx | Float |
      | FFCMS2007FFCSD_Animation_Circle0020.pptx | Shape Out Direction Circle |
      | FFCMS2007FFCSD_Animation_FlashOnce0010.pptx | Flash Once |
      | FFCMS2007FFCSD_Animation_FadedZoom0010.pptx | Zoom |
      | FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx | Swivel |
      | FFCMS2007FFCSD_Animation_Fade0010.pptx | Fade |
      | FFCMS2007FFCSD_Animation_Flip0010.pptx | Flip |
      | FFCMS2007FFCSD_Animation_Diamond0020.pptx | Shape Out Direction Diamond |
      | FFCMS2007FFCSD_Animation_EaseIn0010.pptx | Ease In |
      | FFCMS2007FFCSD_Animation_Compress0010.pptx | Compress |
      | FFCMS2007FFCSD_Animation_Crawl0020.pptx | Crawl From Left Direction |
      | FFCMS2007FFCSD_Animation_Crawl0030.pptx | Crawl From Right Direction |
      | FFCMS2007FFCSD_Animation_Credits0010.pptx | Credits |
      | FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx | Color Typewriter |
      | FFCMS2007FFCSD_Animation_Diamond0010.pptx | Shape In Direction Diamond |
      | FFCMS2007FFCSD_Animation_Dissolve0010.pptx | Dissolve In |
      | FFCMS2007FFCSD_Animation_CurveUp0010.pptx | Curve Up |
