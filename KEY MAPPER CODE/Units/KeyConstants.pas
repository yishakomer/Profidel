unit KeyConstants;

interface

 CONST
  VK_SPACE=32;
  VK_BACKSPACE=8;
  VK_ENTER=13;
  VK_TAB=9;
  VK_33=33;
  VK_34=34;
  VK_35=35;
  VK_36=36;
  VK_37=37;
  VK_38=38;
  VK_39=39;
  VK_40=40;
  VK_41=41;
  VK_42=42;
  VK_43=43;
  VK_44=44;
  VK_45=45;
  VK_46=46;
  VK_47=47;
  //NUMERIC
  VK_0=48;
  VK_1=49;
  VK_2=50;
  VK_3=51;
  VK_4=52;
  VK_5=53;
  VK_6=54;
  VK_7=55;
  VK_8=56;
  VK_9=57;
  VK_58=58;
  VK_59=59;
  VK_60=60;
  //CAPITAL LETTERS
  VK_CA=65;  //CAPITAL A
  VK_CB=66;
  VK_CC=67;
  VK_CD=68;
  VK_CE=69;
  VK_CF=70;
  VK_CG=71;
  VK_CH=72;
  VK_CI=73;
  VK_CJ=74;
  VK_CK=75;
  VK_CL=76;
  VK_CM=77;
  VK_CN=78;
  VK_CO=79;
  VK_CP=80;
  VK_CQ=81;
  VK_CR=82;
  VK_CS=83;
  VK_CT=84;
  VK_CU=85;
  VK_CV=86;
  VK_CW=87;
  VK_CX=88;
  VK_CY=89;
  VK_CZ=90;
  // other chars
  VK_91=91;  //[
  VK_92=92;
  VK_93=93; //]
  VK_94=94;
  VK_95=95;
  VK_96=96;
  //SMALL LETTERS
  VK_SA=97;  //small A  a
  VK_SB=98;
  VK_SC=99;
  VK_SD=100;
  VK_SE=101;
  VK_SF=102;
  VK_SG=103;
  VK_SH=104;
  VK_SI=105;
  VK_SJ=106;
  VK_SK=107;
  VK_SL=108;
  VK_SM=109;
  VK_SN=110;
  VK_SO=111;
  VK_SP=112;
  VK_SQ=113;
  VK_SR=114;
  VK_SS=115;
  VK_ST=116;
  VK_SU=117;
  VK_SV=118;
  VK_SW=119;
  VK_SX=120;
  VK_SY=121;
  VK_SZ=122;
  VK_CTRL=200;

  //AMHARIC LEAD CHARACTERS DECLARATION
  HA1=1;
  LE=2;
  HA2=3;
  ME=4;
  SE1=5;
  RE=6;
  SE2=7;
  SHE=8;
  QE=9;
  KWA=10;
  BE=11;
  VE=12;
  TE=13;
  CHE=14;
  HA3=15;
  NE=16;
  GNEE=17;
  AA1=18;
  KE=19;
  HE=20;
  WE=21;
  AA2=22;
  ZE=23;
  GHE=24;
  YE=25;
  DE=26;
  PPE=27;
  JE=28;
  GE=29;
  GUA=30;
  TEE=31;
  CHEE=32;
  TEA1=33;
  TEA2=34;
  FE=35;
  P=36;
  // NUMBER KEY PAD   CONSTANTS
  NUM_ZERO=37;
  NUM_ONE=38;
  NUM_TWO=39;
  NUM_THREE=40;
  NUM_FOUR=41;
  NUM_FIVE=42;
  NUM_SIX=43;
  NUM_SEVEN=44;
  NUM_EIGHT=45;
  NUM_NINE=46;

  // FORMATING CHARACTERS DECLARATION
  FULL_STOP=120;// .
  SEMI_COLON=121; //;
  COLON=122;  //:
  COMMA=123; //,
  EXCLAMATION=124; //!
  DASH=125;  //-
  SINGLE_QUOTE=126;//'
  DOUBLE_QUOTE=127;//"
  CURLY_BRACKET_LEFT=128;//{
  CURLY_BRACKET_RIGHT=129;//}
  BRACKET_LEFT=130;   //[
  BRACKET_RIGHT=131;  //]
  BRACE_LEFT=132;    //(
  BRACE_RIGHT=133;//)
  TILDE=134; //~
  SBL_AT=135; // @
  SHARP=136; //#
  DOLLAR=137;//$
  PERCENT=138;//%
  CAP=139; //^
  AMPERSAND=140; //&
  STAR=141;  //*
  UNDER_SCORE=142; //_
  EQUAL=143;  //=
  PLUS=144; //+
  SLASH=145; //  /
  BACK_SLASH=146; //   \
  LESS_THAN=147;   //<
  GREATER_THAN=148;//>
  QUESTION_MARK=149;//?
  DIAGONAL_QUOTE=150;//`
  BAR=151;//|

  FULL_STOP_ETH=160;
  SEMI_COLON_ETH=161;
  COLON_ETH=162;
  COMMA_ETH=163;
  EXCLAMATION_ETH=164;
  DASH_ETH=165;
  WORD_SEPARATOR_ETH=166;
  QUESTION_MARK_ETH=177;
  PARAGRAPH_SEPARATOR_ETH=178;
  
  //this are control characters to be used
  CTRL_BACKSPACE=50;
  CTRL_SPACE=51;
  CTRL_ENTER=52;
  CTRL_TAB=53;
  UNKNOWN_KEY=200;
  ETHIOPIA_STANDARD_MODIFIER_C_COMMA=201;
  ETHIOPIA_STANDARD_MODIFIER_SLASH=202;

  AMH_33=60;
  AMH_34=61;
  AMH_35=62;
  AMH_36=63;
  AMH_37=63;
  AMH_38=64;
  AMH_39=65;
  AMH_40=66;
  AMH_41=67;
  AMH_42=68;
  AMH_43=69;
  AMH_44=70;
  AMH_45=71;
  AMH_46=72;
  AMH_47=73;

  AMH_91=74;
  AMH_92=75;
  AMH_93=76;
  AMH_94=77;
  AMH_95=78;
  AMH_96=79;
  //ETHIOPIAN CHARACTERS
  NUM_ETH_ONE=91;
  NUM_ETH_TWO=92;
  NUM_ETH_THREE=93;
  NUM_ETH_FOUR=94;
  NUM_ETH_FIVE=95;
  NUM_ETH_SIX=96;
  NUM_ETH_SEVEN=97;
  NUM_ETH_EIGHT=98;
  NUM_ETH_NINE=99;


  NUM_ETH_TEN=100;
  NUM_ETH_TWENTY=101;
  NUM_ETH_THIRTY=102;
  NUM_ETH_FOURTY=103;
  NUM_ETH_FIFTY=104;
  NUM_ETH_SIXTY=105;
  NUM_ETH_SEVENTY=106;
  NUM_ETH_EIGHTY=107;
  NUM_ETH_NINTY=108;
  NUM_ETH_HUNDRED=109;
  NUM_ETH_THOUSAND=110;

  //AMHARIC COLUMN CONSTANTS SADDES, SEBATTH ETC
  GEEZ=1;
  KAEB=2;
  SALES=3;
  RABE=4;
  HAMES=5;
  SADES=6;
  SABATH=7;
  EIGTH=8;
  NINTH=9;
  TENTH=10;
  ELEVENTH=11;
  TWELFTH=12;


  //virtual keys extended mapping
   VK_EXT33=8;

 //KNOWN ETHIOPIAN FONTS
 GFONT1='Addis98';
 GFONT2='AGF - Dawit';
 GFONT3='AGF - Ejji Tsihuf';
 GFONT4='AGF - Rejim';
 GFONT5='AGF - Yigezu Bisrat';
 GFONT6='AGF - Zemen';
 GFONT7='ALXethiopian';
 GFONT8='ETHIOPIC';
 GFONT9='ET-NCI';
 GFONT10='ET-NCI2000';
 GFONT11='ET-NEBAR';
 GFONT12='ET-NEBAR2000';
 GFONT13='ET-Saba';
 GFONT14='ET-Saba New';
 GFONT15='ET-SAMI';
 GFONT16='ET-SAMI2000';
 GFONT17='Geez';
 GFONT18='Ge''ez-1';
 GFONT19='Ge''ez-1 Numbers';
 GFONT20='Ge''ez-2';
 GFONT21='Ge''ez-3';
 GFONT22='Geezigna';
 GFONT23='GeezNewA';
 GFONT24='GeezNewB';
 GFONT25='Power Geez Unicode1';
 GFONT25_A='Power Geez Unic';
 GFONT26='Power Geez Unicode2';
 GFONT27='Power Geez Unicode3';
 GFONT28='VG Geez Numbers';
 GFONT29='VG2 Agazian';
 GFONT30='VG2 Main';
 GFONT31='VG2 Title';
 GFONT32='VG2000 Agazian';
 GFONT33='VG2000 Main';
 GFONT34='VG2000 Title';
 GFONT35='Visual Geez Unicode';
  GFONT35_A='Visual Geez Unic';
 GFONT36='Visual Geez Unicode Agazian';
 GFONT37='Visual Geez Unicode Title';
 GFONT38='Ethiopia Jiret';
 //the wazema system fonts, A1
 GFONT39='A1 Desta';
 GFONT40='A1 Kidan';
 GFONT41='A1 Mesqel';
 GFONT42='A1 Qelem';
 GFONT43='A1 Tesfa';
 GFONT44='A1 Tsyon';

  //the wazema system fonts, A2
 GFONT45='A2 Desta';
 GFONT46='A2 Kidan';
 GFONT47='A2 Mesqel';
 GFONT48='A2 Qelem';
 GFONT49='A2 Tesfa';
 GFONT50='A2 Tsyon';

 
 GFONT51='Yigezu Bisrat Gothic Goffer';
 GFONT51_A ='Yigezu Bisrat Got'; //ALISAS FOR PHOTSHOP
 GFONT52='Profidel Unicode';
 GFONT53='Profidel Ge';
 GFONT54='Profidel Ge';
 GFONT55='Profidel Geez 1 Numbers';
 GFONT56='Profidel Ge';


type TKeyBoardMode=(KBProfidel,KBTypeWritter,KBEtStandard,KBPowerGeez);
type TFontType=(FTypeGeez,FAgaphari,FAlpas,FGeez,FUnicode,FSamaWarfa,FVisualGeez,
                FAlex,FCompose,FEthiopic,FFedel,FNci,FNci2000,FVG2000,FAlpasNew,FWazema1,FWazema2,fNotSet);
//W in last character means a unicode version
type TEditor=(WordPad,Word,Excel,General,WordPadW,WordW,ExcelW,GeneralW,Auto,ENotSet);
type TfontMode=(ASCII,UNICODE);
type TModifier=(M0,M1,M2,M3,M4,M5,M6,M7,M8,M9,M10,M11,M12);
type TOS=(Win32,Win,WinNT);
implementation

end.
