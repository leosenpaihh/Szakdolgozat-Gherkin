# Csoport: 89
# Feltetel: hasonlo_utasitas_nelkul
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

Feature: OOXML Animation Entrance Effects Support in AOO

  Scenario: AOOTest-1933 Animation Entrance Random Effect
    Given the sample document FFCMS2007FFCSD_Animation_90.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Random Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1935 Animation Entrance Appear Effect
    Given the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Appear Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1952 Animation Entrance Center Revolve Effect
    Given the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Center Revolve Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1939 Animation Entrance Boomerang Effect
    Given the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Boomerang Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1940 Animation Entrance Bounce Effect
    Given the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Bounce Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1941 Animation Entrance Shape In Direction Box Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Box0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape In Direction Box Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1951 Animation Entrance Shape Out Direction Box Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Box0020.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape Out Direction Box Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1953 Animation Entrance Checkerboard Across Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Checkerboard Across Direction Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1992 Animation Entrance Expand Effect
    Given the sample document FFCMS2007FFCSD_Animation_Expand0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Expand Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1958 Animation Entrance Shape In Direction Circle Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape In Direction Circle Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2004 Animation Entrance Fly In From Bottom-Right Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Bottom-Right Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2003 Animation Entrance Fly In From Bottom-Left Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Bottom-Left Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2002 Animation Entrance Fly In From Top Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Top Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2001 Animation Entrance Fly In From Right Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Right Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-2000 Animation Entrance Fly In From Left Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0020.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Left Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1999 Animation Entrance Fly In From Bottom Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fly In From Bottom Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1998 Animation Entrance Float Effect
    Given the sample document FFCMS2007FFCSD_Animation_Float0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Float Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1957 Animation Entrance Shape Out Direction Circle Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape Out Direction Circle Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1996 Animation Entrance Flash Once Effect
    Given the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Flash Once Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1995 Animation Entrance Zoom Effect
    Given the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Zoom Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1994 Animation Entrance Swivel Effect
    Given the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Swivel Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1993 Animation Entrance Fade Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Fade Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1997 Animation Entrance Flip Effect
    Given the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Flip Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1990 Animation Entrance Shape Out Direction Diamond Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape Out Direction Diamond Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1991 Animation Entrance Ease In Effect
    Given the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Ease In Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1960 Animation Entrance Compress Effect
    Given the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Compress Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1975 Animation Entrance Crawl From Left Direction Effect
    Given the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Crawl From Left Direction Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1976 Animation Entrance Crawl From Right Direction Effect
    Given the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Crawl From Right Direction Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1978 Animation Entrance Credits Effect
    Given the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Credits Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1959 Animation Entrance Color Typewriter Effect
    Given the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Color Typewriter Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1981 Animation Entrance Shape In Direction Diamond Shape Effect
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Shape In Direction Diamond Shape Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1988 Input Data In Table
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1989 Animation Entrance Dissolve In Effect
    Given the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Dissolve In Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress

  Scenario: AOOTest-1979 Animation Entrance Curve Up Effect
    Given the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx from svn is opened in MS PowerPoint 2007 and played to observe the Curve Up Entrance animation effect
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5 it displays the same between MS PowerPoint and AOO Impress
