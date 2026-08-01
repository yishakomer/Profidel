unit FedelMapper;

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
     result:=0;
     case MainKey of
       0:
        Result:=0; 
      HA1:
       begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=66 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=67; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=68; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=69; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=70; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=71; end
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
           result:=35  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=73; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=74;end
         else if  SecondKey=keyconstants.SABATH then begin
             result:=58;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=73; end
         else  begin
           result:=0  end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=76; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=77; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=78; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=59;
           result:=76; end
         else  begin
           result:=0  end;
        end;
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
          DelPrevChar:=true;
           result:=80 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
            result:=81; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=82; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=83;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=84; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=85;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            result:=86; end
         else  begin
           result:=0  end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35 end
         else if  SecondKey=keyconstants.SALES then  begin
            DelPrevChar:=true;
            Extension:=38;
            result:=88;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=88; end
         else if  SecondKey=keyconstants.HAMES then begin
            DelPrevChar:=true;
            Extension:=43;
            result:=88;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=89;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=90;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=60;
            result:=88; end
         else  begin
           result:=0 end;

           end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             DelPrevChar:=true;
             result:=92; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=93; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=94; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=96; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=97; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
           result:=98 end
         else begin
           result:=0 end;
        end;
      SE2:
        begin
          If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35; end
         else if  SecondKey=keyconstants.SALES then begin
             result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=100; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=101; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=102; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            result:=103; end
         else begin
           result:=0 end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35  end
         else if  SecondKey=keyconstants.SALES then begin
             result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=105;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=106; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=107;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            result:=108; end
         else  begin
           result:=0 end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=37 end
         else if  SecondKey=keyconstants.SALES then  begin
              result:=42;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=110;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=44; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=111; end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=112; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=115 end
         else if  SecondKey=keyconstants.NINTH then begin
            DelPrevChar:=true;
            result:=116;end
         else if  SecondKey=keyconstants.TENTH then begin
             result:=62; end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=117 end
         else  begin
           result:=0 end;
        end;
      KWA:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin

           result:=0 end
         else if  SecondKey=keyconstants.SALES then  begin
              result:=0; end
         else if  SecondKey=keyconstants.RABE then  begin
             result:=0; end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=0; end
         else if  SecondKey=keyconstants.SADES then begin
              result:=0; end
         else if  SecondKey=keyconstants.SABATH then begin
              result:=0;end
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
      BE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38;    end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=119; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=120; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=121; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then   begin
             DelPrevChar:=true;
             Extension:=59;
             result:=119; end
         else  begin
           result:=0 end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=38;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=252; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=43;   end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=253; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=254; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=252;  end
         else begin
           result:=0  end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
              result:=37 end
         else if  SecondKey=keyconstants.SALES then   begin
              result:=42;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=123; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=44;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=124;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=125; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           result:=126  end
         else  begin
           result:=0 end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=37 end
         else if  SecondKey=keyconstants.SALES then begin
            result:=42;end
         else if  SecondKey=keyconstants.RABE then   begin
             DelPrevChar:=true;
             result:=129; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=44; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=130; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=131; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=132   end
         else    begin
           result:=0  end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=35  end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=134; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=135; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=136;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=58  end
         else if  SecondKey=keyconstants.NINTH then  begin
            result:=61  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=62 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            result:=137;  end
         else   begin
           result:=0  end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            DelPrevChar:=true;
           result:=139 end
         else if  SecondKey=keyconstants.SALES then  begin
            DelPrevChar:=true;
           result:=140; end
         else if  SecondKey=keyconstants.RABE then  begin
            DelPrevChar:=true;
             result:=141;
              end
         else if  SecondKey=keyconstants.HAMES then begin
              DelPrevChar:=true;
              result:=142; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=143; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=144;
           end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=60;
            result:=141; end
         else  begin
           result:=0 end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
               result:=35; end
         else if  SecondKey=keyconstants.SALES then  begin
             result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=147; end
         else if  SecondKey=keyconstants.HAMES then begin
            //DelPrevChar:=true;
             result:=43; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=148; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=149; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=152 end
         else  begin
           result:=0  end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=154;end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=155;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=156; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=157 end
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
           result:=35 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=159; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=161;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=162;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=58 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=61 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=62 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            result:=163;  end
         else  begin
             result:=0 end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=38; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=165;  end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=166; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=167;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=58 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=61 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=62 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            result:=240; end
         else  begin
           result:=0  end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=169  end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             Extension:=42;
             result:=170;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=170; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=44;
             result:=170;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=171;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=172;end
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
           result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=38;
             result:=174; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=174;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=43;
             result:=174;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=175;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=176; end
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
           result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=178; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=43; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=179;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=180;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=178;  end
         else  begin
           result:=0 end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=37;end
         else if  SecondKey=keyconstants.SALES then begin
             result:=42; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=182; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=44; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=183;  end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=184; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           Extension:=60;
           result:=182;  end
         else begin
           result:=0  end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=186   end
         else if  SecondKey=keyconstants.SALES then begin
           DelPrevChar:=true;
           result:=187;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=188;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=189; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=190; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=191; end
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
           result:=193; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=194; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=195; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=196;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=197; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=198;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=195; end
         else begin
           result:=0 end;
        end;
      PPE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=228; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=229;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=230;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            Extension:=59;
            result:=228;    end
         else  begin
           result:=0  end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             result:=203; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=204; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=205; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=206; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=207;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=208;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=205;  end
         else  begin
           result:=0  end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=210; end
         else if  SecondKey=keyconstants.HAMES then begin
             // DelPrevChar:=true;
              result:=43; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=211; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=212; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=58 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=61 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=62 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=213  end
         else  begin
           result:=0   end;
        end;
      GUA:
      // CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      ;
      TEE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=35  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=215; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=216; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=217;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=59;
            result:=215; end
         else begin
           result:=0 end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=220  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=221; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=222;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=223; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=224;end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=225; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=226 end
         else  begin
           result:=0  end;
        end;
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=35 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=38; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=232; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=43; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=233;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=234;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=59;
            result:=232;end
         else  begin
           result:=0  end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=35 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=38;
             result:=236; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=236; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=43;
             result:=236;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=237;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=238; end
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
           result:=241  end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=242;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=243;end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=244;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=245; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=246;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=60;
           result:=243 end
         else  begin
           result:=0  end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
            result:=37 end
         else if  SecondKey=keyconstants.SALES then  begin
            result:=42; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=248; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=44; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=249; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=250; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            result:=60; end
         else  begin
           result:=0  end;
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
      HA1: begin
       CurrMainKey:=65;
      end;
      LE:
       CurrMainKey:=72;
      HA2:
       CurrMainKey:=75;
      ME:
       CurrMainKey:=79;
      SE1:
       CurrMainKey:=87;
      RE:
       CurrMainKey:=91;
      SE2:
       CurrMainKey:=99;
      SHE:
       CurrMainKey:=104;
      QE:
       CurrMainKey:=109;
      KWA:
       CurrMainKey:=0;
      BE:
       CurrMainKey:=118;
      VE:
       CurrMainKey:=251;
      TE:
       CurrMainKey:=122;
      CHE:
       CurrMainKey:=128;
      HA3:
       CurrMainKey:=133;
      NE:
       CurrMainKey:=138;
      GNEE:
       CurrMainKey:=146;
      AA1:
       CurrMainKey:=153;
      KE:
       CurrMainKey:=158;
      HE:
       CurrMainKey:=164;
      WE:
       CurrMainKey:=168;
      AA2:
       CurrMainKey:=173;
      ZE:
       CurrMainKey:=177;
      GHE:
       CurrMainKey:=181;
      YE:
       CurrMainKey:=185;
      DE:
       CurrMainKey:=192;
      PPE:
       CurrMainKey:=227;
      JE:
       CurrMainKey:=202;
      GE:
       CurrMainKey:=209;
      GUA:
       CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      TEE:
       CurrMainKey:=214;
      CHEE:
       CurrMainKey:=219;
      TEA1:
       CurrMainKey:=231;
      TEA2:
       CurrMainKey:=235;
      FE:
       CurrMainKey:=239;
      P:
       CurrMainKey:=247;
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
      COLON_ETH:CurrMainKey:=0;

      COMMA:CurrMainKey:=0;
      COMMA_ETH:CurrMainKey:=0;

      SEMI_COLON:CurrMainKey:=0;
      SEMI_COLON_ETH:CurrMainKey:=0;

      DASH:CurrMainKey:=45;
      DASH_ETH:CurrMainKey:=0;

      EXCLAMATION:CurrMainKey:=33;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=0;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=0;
      WORD_SEPARATOR_ETH:CurrMainKey:=0;

      SINGLE_QUOTE:CurrMainKey:=0;//'
      DOUBLE_QUOTE:CurrMainKey:=199;//"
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
      PERCENT:CurrMainKey:=0;//%
      CAP:CurrMainKey:=0; //^
      AMPERSAND:CurrMainKey:=0; //&
      STAR:CurrMainKey:=0;  //*
      UNDER_SCORE:CurrMainKey:=0; //_
      EQUAL:CurrMainKey:=0;  //=
      PLUS:CurrMainKey:=0; //+
      SLASH:CurrMainKey:=47; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=0;   //<
      GREATER_THAN:CurrMainKey:=0;//>
      QUESTION_MARK:CurrMainKey:=63;//?
      DIAGONAL_QUOTE:CurrMainKey:=0;//`
      BAR:CurrMainKey:=0;//|
    
     else
       begin
        CurrMainKey:=0;
        //OtherChar:=true;
       end

     end;
    end;
     CurrentIndex:=MainKey;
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


 