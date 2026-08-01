unit AlpasNewMapper;

interface
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;
 function GetSecondary(var MainKey :longint;var SecondKey:longint):Longint;
 function DeletePreviousChar:Boolean;
 function HasExtension:LongInt;
 function GetLastMainKey:LongInt;
implementation
 uses
  KeyConstants;
 var
  CurrMainKey:Longint;
  CurrentIndex:LongInt;
  DelPrevChar:Boolean;
  Extension:LongInt;

 function GetSecondary(var MainKey:longint;var SecondKey:longint):Longint;
  begin
    DelPrevChar:=false;
    Extension:=0;
     case MainKey of
       0:
        Result:=0;
      HA1:
       begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=243;
             result:=66; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=66; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=247;
             result:=66; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=67; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=68; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      LE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=70; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=71;end
         else if  SecondKey=keyconstants.SABATH then begin
             result:=249;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=70; end
         else  begin
           result:=0  end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=74; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=75; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=76; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=252;
           result:=74; end
         else  begin
           result:=0  end;
        end;
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=243;
             result:=78; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=78; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=247;
             result:=78;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=79; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=80;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=254;
            result:=78; end
         else  begin
           result:=0  end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
            DelPrevChar:=true;
            Extension:=243;
            result:=82;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=82; end
         else if  SecondKey=keyconstants.HAMES then begin
            DelPrevChar:=true;
            Extension:=247;
            result:=82;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=83;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=84;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=254;
            result:=82; end
         else  begin
           result:=0 end;

           end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             DelPrevChar:=true;
             result:=86; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=87; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=88; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=89; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=90; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=91; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=229 end
         else begin
           result:=0 end;
        end;
      SE2:
        begin
          If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=93; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=94; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=95; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=93; end
         else begin
           result:=0 end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then begin
             result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=97;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=98; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=99;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=97; end
         else  begin
           result:=0 end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=101 end
         else if  SecondKey=keyconstants.SALES then  begin
            result:=245;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=102;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=248; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=103; end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=104; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=234 end
         else if  SecondKey=keyconstants.NINTH then begin
             result:=250;end
         else if  SecondKey=keyconstants.TENTH then begin
              result:=251; end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=235 end
         else  begin
           DelPrevChar:=true;
           result:=236; end;
        end;
      KWA:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=225 end
         else if  SecondKey=keyconstants.SALES then  begin
              result:=245; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=226; end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=248; end
         else if  SecondKey=keyconstants.SADES then begin
              DelPrevChar:=true;
              result:=227; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=228;end
         else if  SecondKey=keyconstants.EIGTH then begin
               result:=249 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=250; end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=251; end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=253 end
         else  begin
           result:=0  end;
        end;
      BE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243;    end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=106; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=107; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=108; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then   begin
             DelPrevChar:=true;
             Extension:=252;
             result:=106; end
         else  begin
           result:=0 end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=243;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=221; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=246;   end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=222; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=223; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=254;
            result:=221;  end
         else begin
           result:=0  end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=110 end
         else if  SecondKey=keyconstants.SALES then   begin
             result:=245;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=111; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=248;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=112;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=113; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           result:=254  end
         else  begin
           result:=0 end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=115 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=245;end
         else if  SecondKey=keyconstants.RABE then   begin
             DelPrevChar:=true;
             result:=116; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=248; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=117; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=118; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=254   end
         else    begin
           result:=0  end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=120; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=247;end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=121; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=122;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=249  end
         else if  SecondKey=keyconstants.NINTH then  begin
            result:=251  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=250  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           result:=253;  end
         else   begin
           result:=255  end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then  begin
            DelPrevChar:=true;
             result:=124; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=125; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=126;   end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=254;
            result:=124; end
         else  begin
           result:=0 end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
               result:=240; end
         else if  SecondKey=keyconstants.SALES then  begin
             result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=129; end
         else if  SecondKey=keyconstants.HAMES then begin
            //DelPrevChar:=true;
             result:=247; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=130; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=131; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=253;
           result:=129; end
         else  begin
           result:=0  end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=244; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=133;end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=247;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=134;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=135; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=233 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0 end;
        end;
      KE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0   end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=244; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=137; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=138;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=139;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=249 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=250 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=251 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=137;  end
         else  begin
           DelPrevChar:=true;
           Extension:=255;
           result:=137 end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=243; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=141;  end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=142; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=143;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=249 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=250 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=251 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=141; end
         else  begin
            DelPrevChar:=true;
            Extension:=255;
            result:=141;  end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=145  end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             Extension:=245;
             result:=146;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=146; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=248;
             result:=146;end
         else if  SecondKey=keyconstants.SADES then begin
             result:=240;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=147;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else  begin
           result:=0 end;
        end;
      AA2:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=243;
             result:=149; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=149;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=246;
             result:=149;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=150;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=151; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0  end
         else begin
           result:=0 end;
        end;
      ZE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=153; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=154;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=155;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=153;  end
         else  begin
           result:=0 end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=242;end
         else if  SecondKey=keyconstants.SALES then begin
             result:=245; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=157; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=248; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=158;  end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=159; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           Extension:=254;
           result:=157  end
         else begin
           result:=0  end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=162   end
         else if  SecondKey=keyconstants.SALES then begin
           DelPrevChar:=true;
           result:=163;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=164;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=165; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=166; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=167; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0     end
         else   begin
           result:=0  end;
        end;
      DE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=169; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=243;
             result:=170; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=170; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=171;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=172; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=173;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=170; end
         else begin
           result:=0 end;
        end;
      PPE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            DelPrevChar:=true;
            result:=196 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=197; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=198;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=199;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            Extension:=252;
            result:=197;    end
         else  begin
           result:=0  end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             result:=175; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=245;
             result:=176; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=176; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=177; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=178;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=179;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=253;
            result:=176;  end
         else  begin
           result:=0  end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=181; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=182; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=183; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=249 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=250 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=251 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=232  end
         else  begin
           result:=255   end;
        end;
      GUA:
      begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then  begin
            DelPrevChar:=true;
             result:=38; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=42; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=35;   end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
               result:=0; end
         else  begin
           result:=0 end;
        end;
      TEE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=240  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=185; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=186; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=187;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=253;
            result:=185; end
         else begin
           result:=0 end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=189  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=190; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=191;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=192; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=193;end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=194; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0 end
         else  begin
           result:=0  end;
        end;
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=201 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=243; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=202; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=246; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=203;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=204;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=252;
            result:=202;end
         else  begin
           result:=0  end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=240 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=243;
             result:=206; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=206; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=247;
             result:=206;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=207;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=208; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           result:=0    end
         else   begin
           result:=0  end;
        end;
      FE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=210  end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=211;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=212;end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=213;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=214; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=215;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=254;
           result:=212 end
         else  begin
           result:=0  end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=242 end
         else if  SecondKey=keyconstants.SALES then  begin
             result:=245; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=217; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=248; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=218; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=219; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            result:=254; end
         else  begin
           result:=0;  end;
        end;
     else
       result:=0;
     end;

  end;
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;

  begin
   DelPrevChar:=false;
   Extension:=0;
   if (otherChar=true) then
    begin
     Result:=MainKey
    end
   else
    begin
     case MainKey of
      HA1:
       CurrMainKey:=65;
      LE:
       CurrMainKey:=69;
      HA2:
       CurrMainKey:=72;
      ME:
       CurrMainKey:=77;
      SE1:
       CurrMainKey:=81;
      RE:
       CurrMainKey:=85;
      SE2:
       CurrMainKey:=92;
      SHE:
       CurrMainKey:=96;
      QE:
       CurrMainKey:=100;
      KWA:
       CurrMainKey:=224;
      BE:
       CurrMainKey:=105;
      VE:
       CurrMainKey:=220;
      TE:
       CurrMainKey:=109;
      CHE:
       CurrMainKey:=114;
      HA3:
       CurrMainKey:=119;
      NE:
       CurrMainKey:=123;
      GNEE:
       CurrMainKey:=128;
      AA1:
       CurrMainKey:=132;
      KE:
       CurrMainKey:=136;
      HE:
       CurrMainKey:=140;
      WE:
       CurrMainKey:=144;
      AA2:
       CurrMainKey:=148;
      ZE:
       CurrMainKey:=152;
      GHE:
       CurrMainKey:=156;
      YE:
       CurrMainKey:=161;
      DE:
       CurrMainKey:=168;
      PPE:
       CurrMainKey:=195;
      JE:
       CurrMainKey:=174;
      GE:
       CurrMainKey:=180;
      GUA:
       CurrMainKey:=73;
      TEE:
       CurrMainKey:=184;
      CHEE:
       CurrMainKey:=188;
      TEA1:
       CurrMainKey:=200;
      TEA2:
       CurrMainKey:=205;
      FE:
       CurrMainKey:=209;
      P:
       CurrMainKey:=216;
      CTRL_BACKSPACE:
            CurrMainKey :=VK_BACKSPACE;
      CTRL_SPACE:
          CurrMainKey:=VK_SPACE;
      CTRL_ENTER:
          CurrMainKey:=VK_ENTER;
     CTRL_TAB:CurrMainkey:=VK_TAB;
       //NUMBERS PROCESSOR
      NUM_ZERO:CurrMainKey:=48;

      NUM_ONE:CurrMainKey:=49;
      NUM_ETH_HUNDRED:CurrMainKey:=49;
      NUM_ETH_TEN:CurrMainKey:=49;
      NUM_ETH_ONE:CurrMainKey:=49;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=50;
      NUM_ETH_TWENTY:CurrMainKey:=50;
      NUM_ETH_TWO:CurrMainKey:=50;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=51;
      NUM_ETH_THREE:CurrMainKey:=51;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=52;
      NUM_ETH_FOUR:CurrMainKey:=52;

      NUM_FIVE:CurrMainKey:=53;
      NUM_ETH_FIFTY:CurrMainKey:=53;
      NUM_ETH_FIVE:CurrMainKey:=53;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=54;
      NUM_ETH_SIX:CurrMainKey:=54;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=55;
      NUM_ETH_SEVEN:CurrMainKey:=55;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=56;
      NUM_ETH_EIGHT:CurrMainKey:=56;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=57;
      NUM_ETH_NINE:CurrMainKey:=57;
        //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=0;
      FULL_STOP_ETH:CurrMainKey:=0;

          COLON:CurrMainKey:=0;
      COLON_ETH:CurrMainKey:=38;

      COMMA:CurrMainKey:=44;
      COMMA_ETH:CurrMainKey:=64;

      SEMI_COLON:CurrMainKey:=0;
      SEMI_COLON_ETH:CurrMainKey:=59;

      DASH:CurrMainKey:=45;
      DASH_ETH:CurrMainKey:=35;

      EXCLAMATION:CurrMainKey:=33;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=0;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=0;
      WORD_SEPARATOR_ETH:CurrMainKey:=58;

      SINGLE_QUOTE:CurrMainKey:=0;//'
      DOUBLE_QUOTE:CurrMainKey:=34;//"
      CURLY_BRACKET_LEFT:CurrMainKey:=0;//{
      CURLY_BRACKET_RIGHT:CurrMainKey:=0;//}
      BRACKET_LEFT:CurrMainKey:=0;   //[
      BRACKET_RIGHT:CurrMainKey:=0;  //]
      BRACE_LEFT:CurrMainKey:=40;    //(
      BRACE_RIGHT:CurrMainKey:=41;//)
      TILDE:CurrMainKey:=0; //~
      SBL_AT:CurrMainKey:=0; // @
      SHARP:CurrMainKey:=0; //#
      DOLLAR:CurrMainKey:=36;//$
      PERCENT:CurrMainKey:=37;//%
      CAP:CurrMainKey:=0; //^
      AMPERSAND:CurrMainKey:=0; //&
      STAR:CurrMainKey:=0;  //*
      UNDER_SCORE:CurrMainKey:=0; //_
      EQUAL:CurrMainKey:=61;  //=
      PLUS:CurrMainKey:=43; //+
      SLASH:CurrMainKey:=0; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=60;   //<
      GREATER_THAN:CurrMainKey:=62;//>
      QUESTION_MARK:CurrMainKey:=63;//?
      DIAGONAL_QUOTE:CurrMainKey:=0;//`
      BAR:CurrMainKey:=0;//|
     else
       begin
        CurrMainKey:=MainKey;
        //OtherChar:=true;
       end

     end;
    end;
     CurrentIndex:=0;
     result:=CurrMainKey;
  end;
 function DeletePreviousChar:Boolean;
  begin
     result:=DelPrevChar;
  end;
 function HasExtension:LongInt;
  begin
     result:=Extension;
  end;
 function GetLastMainKey:LongInt;
  begin
      result:=CurrentIndex;
  end;

end.


