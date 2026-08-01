unit Wazema1;


interface
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;
 function GetSecondary(var MainKey :longint;var SecondKey:longint):Longint;
 function DeletePreviousChar:Boolean;
 function HasExtension:LongInt;
 function GetLastMainKey:integer;
 Function MainKeyExtStatus:LongInt;
implementation
 uses
  KeyConstants;
 var
  CurrMainKey:Longint;
  CurrentIndex:LongInt;
  DelPrevChar:Boolean;
  Extension:LongInt;
  IsMainKeyExt:LongInt;
 Function MainKeyExtStatus:LongInt;
 begin
    MainKeyExtStatus:=IsMainKeyExt;
 end;
 function GetSecondary(var MainKey:longint;var SecondKey:longint):Longint;
  begin
    DelPrevChar:=false;
    Extension:=0;
    IsMainKeyExt:=0;
     case MainKey of
      HA1:
       begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=79;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=80;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=81;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=82;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=83;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=84;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      LE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=153;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
            DelPrevChar:=true;
             result:=154;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=155;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=156;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=157;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=158;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=107;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=108;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=109;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=110;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=111;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=112;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=162;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=163;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=164;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=165;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=166;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=167;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=183
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=184;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=185;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=186;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=187;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=188;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=225;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
            // Extension:=252;
             result:=226;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=227;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=228;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=229;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=230;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      SE2:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=232;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=233;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=234;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=235;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=236;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=237;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=232;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=233;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=234;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
              DelPrevChar:=true;
              result:=235;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=236;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=237;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=218;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=219;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=220;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=221;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=222;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=223;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
           // DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           //DelPrevChar:=true;
           result:=0
          end;
        end;
      KWA:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=218
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=219;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=220;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=221;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=222;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=223;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            //DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           //DelPrevChar:=true;
           result:=0
          end;
        end;
      BE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=43
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=45;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=47;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=58;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=60;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=61;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=43
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=45;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=47;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            DelPrevChar:=true;
             result:=58;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=60;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=61;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=240
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=241;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=242;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=243;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=244;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=245;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=240
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=241;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=242;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
               result:=243;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=244;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=245;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=114
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=115;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=116;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=117;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=118;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=119;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            //DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
          // DelPrevChar:=true;
           result:=0
          end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=169
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            DelPrevChar:=true;
             result:=170;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
            DelPrevChar:=true;
             result:=171;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=172;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=173;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=174;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=176;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=177;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=178;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=179;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=180;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=181;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=35
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=36;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=37;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=38;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=40;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=41;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      KE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=145
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=146;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=147;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=148;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=149;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=150;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            //DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
           //DelPrevChar:=true;
           result:=0
          end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=145
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=146;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=147;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=148;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=149;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=150;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           //DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
           // DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
          // DelPrevChar:=true;
           result:=0
          end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=86
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=87;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=88;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=89;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=90;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=91;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      AA2:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=190
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=191;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=192;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            result:=193;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=194;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=195;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      ZE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=93
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=94;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=95;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=96;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=97;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=98;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=100;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=101;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=102;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=103;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=104;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=105;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=137;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=138;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=139;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=140;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=141;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=142;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      DE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=71;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;

             result:=72;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=73;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=74;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=75;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=76;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      PPE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=204
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=205;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=206;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=207;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=208;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=209;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
             DelPrevChar:=true;
             result:=71;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=72;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=73;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=74;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=75;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=76;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0;
          end
         else
          begin
           result:=0
          end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=64
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=65;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=66;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=67;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=68;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=69;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           // DelPrevChar:=true;
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
           // DelPrevChar:=true;
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          //DelPrevChar:=true;
           result:=0
          end
         else
          begin
          //DelPrevChar:=true;
           result:=0
          end;
        end;
      GUA:
     begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
          DelPrevChar:=true;
           result:=64;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
           DelPrevChar:=true;
             result:=65;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=66;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            DelPrevChar:=true;
             result:=67;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=68;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=69;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      TEE:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=121;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=122;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=123;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
           DelPrevChar:=true;
             result:=124;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=125;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=126;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=130
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=131;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=132;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=133;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=134;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=135;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=204
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=205;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=206;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
              result:=207;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=208;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=209;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=211
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=212;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=213;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
              result:=214;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=215;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=216;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          // DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      FE:
        begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=197
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=198;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=199;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=200;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=201;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=202;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.KAEB then
          begin
           DelPrevChar:=true;
           result:=249
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
            // Extension:=252;
             result:=250;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=251;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=252;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=253;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=254;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           result:=0
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            result:=0
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           result:=0
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          //DelPrevChar:=true;
           result:=0
          end
         else
          begin
           result:=0
          end;
        end;
     else
       result:=MainKey;
     end;

  end;
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;

  begin
   DelPrevChar:=false;
   Extension:=0;
   IsMainKeyExt:=0;
   if (otherChar=true) then
    begin
     Result:=0;
     CurrMainKey:=0;
    end
   else
    begin

     case MainKey of
     0: begin CurrMainKey:=0;
        CurrentIndex:=0;
         end;
      HA1: begin

       CurrMainKey:=78;
       CurrentIndex:=HA1;

        end;
      LE: begin
        CurrMainKey:=152;
        CurrentIndex:=LE;
        end;
      HA2: BEGIN
       CurrMainKey:=106;
       CurrentIndex:=HA2;
       end;
      ME: begin
       CurrMainKey:=161;
       CurrentIndex:=ME;
       end;
      SE1:  begin
       CurrMainKey:=182;
       CurrentIndex:=SE1;
       end;
      RE: begin
       CurrMainKey:=224;
       CurrentIndex:=RE;
       end;
      SE2: begin
       CurrMainKey:=231;
       CurrentIndex:=SE2;
       end;
      SHE:begin
       CurrMainKey:=238;
       Extension:=231;
       IsMainKeyExt:=1;
       CurrentIndex:=SHE;
       end;
      QE: begin
       CurrMainKey:=217;
       CurrentIndex:=QE;
       end;
      KWA:begin
       CurrMainKey:=246;
       Extension:=217;
       IsMainKeyExt:=1;
       CurrentIndex:=KWA;
       end;
      BE:begin
       CurrMainKey:=42;
       CurrentIndex:=BE;
       end;
      VE:begin
       CurrMainKey:=62;
       Extension:=42;
       IsMainKeyExt:=1;
       CurrentIndex:=VE;
       end;
      TE: begin
       CurrMainKey:=239;
       CurrentIndex:=TE;
       end;
      CHE: begin
       CurrMainKey:=246;
       Extension:=239;
       IsMainKeyExt:=1;
       CurrentIndex:=CHE;
       end;
      HA3:begin
       CurrMainKey:=113;
       CurrentIndex:=HA3;
       end;
      NE:begin
       CurrMainKey:=168;
       CurrentIndex:=NE;
       end;
      GNEE: begin
       CurrMainKey:=175;
       CurrentIndex:=GNEE;
       end;
      AA1: begin
       CurrMainKey:=33;
       CurrentIndex:=AA1;
       end;
      KE:begin
       CurrMainKey:=144;
       CurrentIndex:=KE;
       end;
      HE:begin
       CurrMainKey:=151;
       Extension:=144;
       IsMainKeyExt:=1;
       CurrentIndex:=HE;
       end;
      WE:begin
       CurrMainKey:=85;
       CurrentIndex:=WE;
       end;
      AA2:
       begin
       CurrMainKey:=189;
       CurrentIndex:=AA2;
       end;
      ZE:begin
       CurrMainKey:=92;
       CurrentIndex:=ZE;
       end;
      GHE: begin
       CurrMainKey:=99;
       CurrentIndex:=GHE;
       end;
      YE: begin
       CurrMainKey:=136;
       CurrentIndex:=YE;
       end;
      DE: begin
       CurrMainKey:=70;
       CurrentIndex:=DE;
       end;
      PPE:begin
       CurrMainKey:=247;
       Extension:=203;
       IsMainKeyExt:=1;
       CurrentIndex:=PPE;
       end;
      JE:begin
       CurrMainKey:=77;
       Extension:=70;
       IsMainKeyExt:=1;
       CurrentIndex:=JE;
       end;
      GE:begin
       CurrMainKey:=63;
       CurrentIndex:=GE;
       end;
      GUA:begin
       CurrMainKey:=77;
       Extension:=63;
       IsMainKeyExt:=1;
       CurrentIndex:=GUA;
       end;
      TEE:begin
       CurrMainKey:=120;
       CurrentIndex:=TEE;
       end;
      CHEE:begin
       CurrMainKey:=129;
       CurrentIndex:=CHEE;
       end;
      TEA1:begin
       CurrMainKey:=203;
       CurrentIndex:=TEA1;
       end;
      TEA2:begin
       CurrMainKey:=210;
       CurrentIndex:=TEA2;
       end;
      FE: begin
       CurrMainKey:=196;
       CurrentIndex:=FE;
       end;
      P:begin
       CurrMainKey:=248;
       CurrentIndex:=P;
       end;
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
      NUM_ETH_HUNDRED:CurrMainKey:=0;
      NUM_ETH_TEN:CurrMainKey:=0;
      NUM_ETH_ONE:CurrMainKey:=0;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=0;
      NUM_ETH_TWENTY:CurrMainKey:=0;
      NUM_ETH_TWO:CurrMainKey:=0;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=0;
      NUM_ETH_THREE:CurrMainKey:=0;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=0;
      NUM_ETH_FOUR:CurrMainKey:=0;

      NUM_FIVE:CurrMainKey:=0;
      NUM_ETH_FIFTY:CurrMainKey:=0;
      NUM_ETH_FIVE:CurrMainKey:=0;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=0;
      NUM_ETH_SIX:CurrMainKey:=0;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=0;
      NUM_ETH_SEVEN:CurrMainKey:=0;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=0;
      NUM_ETH_EIGHT:CurrMainKey:=0;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=0;
      NUM_ETH_NINE:CurrMainKey:=0;
         //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=46;
      FULL_STOP_ETH:CurrMainKey:=255;

      COLON:CurrMainKey:=0;
      COLON_ETH:CurrMainKey:=44;//4965;

      COMMA:CurrMainKey:=0;
      COMMA_ETH:CurrMainKey:=0;//4963;

      SEMI_COLON:CurrMainKey:=0;
      SEMI_COLON_ETH:CurrMainKey:=59;//4964;

      DASH:CurrMainKey:=0;
      DASH_ETH:CurrMainKey:=0;//4966;

      EXCLAMATION:CurrMainKey:=0;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=0;//4967;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=0;//4968;
      WORD_SEPARATOR_ETH:CurrMainKey:=159;//4961;

      SINGLE_QUOTE:CurrMainKey:=0;//'
      DOUBLE_QUOTE:CurrMainKey:=0;//"
      CURLY_BRACKET_LEFT:CurrMainKey:=0;//{
      CURLY_BRACKET_RIGHT:CurrMainKey:=0;//}
      BRACKET_LEFT:CurrMainKey:=0;   //[
      BRACKET_RIGHT:CurrMainKey:=0;  //]
      BRACE_LEFT:CurrMainKey:=0;    //(
      BRACE_RIGHT:CurrMainKey:=0;//)
      TILDE:CurrMainKey:=0; //~
      SBL_AT:CurrMainKey:=0; // @
      SHARP:CurrMainKey:=0; //#
      DOLLAR:CurrMainKey:=0;//$
      PERCENT:CurrMainKey:=0;//%
      CAP:CurrMainKey:=0; //^
      AMPERSAND:CurrMainKey:=0; //&
      STAR:CurrMainKey:=0;  //*
      UNDER_SCORE:CurrMainKey:=0; //_
      EQUAL:CurrMainKey:=0;  //=
      PLUS:CurrMainKey:=0; //+
      SLASH:CurrMainKey:=0; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=0;   //<
      GREATER_THAN:CurrMainKey:=0;//>
      QUESTION_MARK:CurrMainKey:=0;//?
      DIAGONAL_QUOTE:CurrMainKey:=0;//`
      BAR:CurrMainKey:=0;//|
      UNKNOWN_KEY:CurrMainKey:=0;
     else
       begin
        CurrMainKey:=0;
        //OtherChar:=true;
       end

     end;
    end;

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
 function GetLastMainKey:integer;
  begin
      result:=CurrentIndex;
  end;
initialization
  CurrentIndex:=4;
end.


