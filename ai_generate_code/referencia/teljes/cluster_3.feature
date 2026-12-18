# Cluster: 3
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 3

# Source: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
    Scenario: AOOTest-1916 Animation-Emphasis-Basic-75 Amount Transparency Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0030.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
    Scenario: AOOTest-1915 Animation-Emphasis-Basic-100 Amount Transparency Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0040.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
    Scenario: AOOTest-1909 Animation-Emphasis-Basic-Style Emphasis Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
    Scenario: AOOTest-1913 Animation-Emphasis-Basic-50 Amount Transparency Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0020.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
    Scenario: AOOTest-1912 Animation-Emphasis-Basic-25 Amount Transparency Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0010.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
    Scenario: AOOTest-1911 Animation-Emphasis-Basic-Red Color Teeter Effect
        Given Open the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 ,Play it by main menu (or press F5) and See animation effect (see attached : FFCMS2007FFCSD_Animation_Teeter0020.avi)
        When Open it in AOO
        Then It can be opened successfully
        When Play it by main menu(or press F5)
        Then It displays same between MS PowerPoint and AOO Impress
