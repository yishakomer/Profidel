unit AlexEthMapper;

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
           result:=131 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=94;
             result:=190; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=190; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=133;
             result:=190; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=85; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=210; end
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
          // DelPrevChar:=true;
           result:=131  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=174; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=76;end
         else if  SecondKey=keyconstants.SABATH then begin
             result:=201;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=174; end
         else  begin
           result:=0  end;
        end;
      HA2:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
                DelPrevChar:=true;
                result:=0; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=72; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=0; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=0; end
         else  begin
           result:=0  end;
        end;
      ME:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=94;
             result:=236; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=236; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=133;
             result:=236;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=77; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=192;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=162;
            result:=236; end
         else  begin
           result:=0  end;
        end;
      SE1:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then  begin
            DelPrevChar:=true;
            Extension:=94;
            result:=181;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
            // Extension:=95;
             result:=181; end
         else if  SecondKey=keyconstants.HAMES then begin
            DelPrevChar:=true;
            Extension:=133;
            result:=181;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=67;end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=212;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=162;
            result:=181; end
         else  begin
           result:=0 end;

           end;
      RE:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             DelPrevChar:=true;
             result:=221; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=222; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=153; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=0; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=82; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=197; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=223 end
         else begin
           result:=0 end;
        end;
      SE2:
        begin
          If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=177; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=83; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=206; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=177; end
         else begin
           result:=0 end;
        end;
      SHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131  end
         else if  SecondKey=keyconstants.SALES then begin
             result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=225;end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=125; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=224;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=225; end
         else  begin
           result:=0 end;
        end;
      QE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=62 end
         else if  SecondKey=keyconstants.SALES then  begin
              result:=35;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=154;end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=134; end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=81; end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=214; end
         else if  SecondKey=keyconstants.EIGTH then begin
             result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
              result:=0;end
         else if  SecondKey=keyconstants.TENTH then begin
              result:=0; end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=229 end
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
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94;    end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=178; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=66; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=207; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then   begin
             DelPrevChar:=true;
             Extension:=161;
             result:=178; end
         else  begin
           result:=0 end;
        end;
      VE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=94;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=139; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=95;   end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=86; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=140; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=139;  end
         else begin
           result:=0  end;
        end;
      TE:
       begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then  begin
             result:=62 end
         else if  SecondKey=keyconstants.SALES then   begin
              result:=35;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=170; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=134;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=84;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=196; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            result:=163  end
         else  begin
           result:=0 end;
        end;
      CHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
              result:=62 end
         else if  SecondKey=keyconstants.SALES then begin
                result:=35;end
         else if  SecondKey=keyconstants.RABE then   begin
             DelPrevChar:=true;
             result:=234; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=134; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=123; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=200; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
             result:=163   end
         else    begin
           result:=0  end;
        end;
      HA3:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           result:=131  end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=184; end
         else if  SecondKey=keyconstants.HAMES then  begin
             result:=133;end
         else if  SecondKey=keyconstants.SADES then  begin
             DelPrevChar:=true;
             result:=60; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=0;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then  begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            result:=231;  end
         else   begin
           result:=0  end;
        end;
      NE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then  begin
            DelPrevChar:=true;
             result:=179; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=133; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=78; end
         else if  SecondKey=keyconstants.SABATH then begin
              DelPrevChar:=true;
              result:=209;
           end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=162;
            result:=179; end
         else  begin
           result:=0 end;
        end;
      GNEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
               result:=62; end
         else if  SecondKey=keyconstants.SALES then  begin
             result:=35; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=188; end
         else if  SecondKey=keyconstants.HAMES then begin
            //DelPrevChar:=true;
             result:=134; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=73; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=218; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=163;
           result:=188 end
         else  begin
           result:=0  end;
        end;
      AA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=0;end
         else if  SecondKey=keyconstants.HAMES then  begin
              result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=65;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=193; end
         else if  SecondKey=keyconstants.EIGTH then begin
           DelPrevChar:=true;
           result:=137 end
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
           result:=131 end
         else if  SecondKey=keyconstants.SALES then  begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=183; end
         else if  SecondKey=keyconstants.HAMES then  begin
            result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=75;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=215;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=183;  end
         else  begin
           DelPrevChar:=true;
           result:=0 end;
        end;
      HE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
             result:=94; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=148;  end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=126; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=156;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=148; end
         else  begin
           result:=0  end;
        end;
      WE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           DelPrevChar:=true;
           result:=136  end
         else if  SecondKey=keyconstants.SALES then   begin
             DelPrevChar:=true;
             Extension:=35;
             result:=167;end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=167; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=134;
             result:=167;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=87;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=191;end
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
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=94;
             result:=185; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=185;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=133;
             result:=185;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=79;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=138; end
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
           result:=131 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=186; end
         else if  SecondKey=keyconstants.HAMES then begin
            result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=90;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=216;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0   end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=186;  end
         else  begin
           result:=0 end;
        end;
      GHE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=131;end
         else if  SecondKey=keyconstants.SALES then begin
             result:=94; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=166; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=124;  end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=217; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
           DelPrevChar:=true;
           Extension:=161;
           result:=166  end
         else begin
           result:=0  end;
        end;
      YE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=199   end
         else if  SecondKey=keyconstants.SALES then begin
           DelPrevChar:=true;
           result:=135;  end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=182;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=226; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=89; end
         else if  SecondKey=keyconstants.SABATH then begin
             //DelPrevChar:=true;
              result:=131; end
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
           Extension:=131;
           result:=235; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=94;
             result:=235; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=235; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=95;
             result:=235;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=68; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=204;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=235; end
         else begin
           result:=0 end;
        end;
      PPE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=38 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=173; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=63;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=152;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then  begin
            DelPrevChar:=true;
            result:=0;    end
         else  begin
           result:=0  end;
        end;
      JE:
         begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
             DelPrevChar:=true;
             extension:=38;
             result:=233; end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             Extension:=64;
             result:=233; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=233; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
            extension:=95;
             result:=233; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=74;end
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
            result:=233;  end
         else  begin
           result:=0  end;
        end;
      GE:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=172; end
         else if  SecondKey=keyconstants.HAMES then begin
             // DelPrevChar:=true;
              result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=71; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=198; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=230  end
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
           result:=131  end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=189; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=69; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=213;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then  begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            DelPrevChar:=true;
            Extension:=161;
            result:=189; end
         else begin
           result:=0 end;
        end;
      CHEE:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then  begin
           DelPrevChar:=true;
           result:=130  end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             result:=227; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=180;end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             result:=228; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=88;end
         else if  SecondKey=keyconstants.SABATH then  begin
             DelPrevChar:=true;
             result:=211; end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           result:=0 end
         else  begin
           result:=0  end;
        end;
      TEA1:
        begin
         If SecondKey=keyconstants.GEEZ then  begin
           result:=0 end
         else if  SecondKey=keyconstants.KAEB then begin
             result:=42 end
         else if  SecondKey=keyconstants.SALES then begin
           result:=94; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=169; end
         else if  SecondKey=keyconstants.HAMES then begin
             result:=95; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=58;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
              result:=195;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0  end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
            Extension:=161;
            result:=169;end
         else  begin
           result:=0  end;
        end;
      TEA2:
        begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
           result:=131 end
         else if  SecondKey=keyconstants.SALES then  begin
             DelPrevChar:=true;
             Extension:=94;
             result:=175; end
         else if  SecondKey=keyconstants.RABE then  begin
             DelPrevChar:=true;
             result:=175; end
         else if  SecondKey=keyconstants.HAMES then begin
             DelPrevChar:=true;
             Extension:=133;
             result:=175;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=34;end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=203; end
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
           result:=219  end
         else if  SecondKey=keyconstants.SALES then begin
             DelPrevChar:=true;
             result:=220;end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=168;end
         else if  SecondKey=keyconstants.HAMES then  begin
             DelPrevChar:=true;
             result:=0;end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=70; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=194;end
         else if  SecondKey=keyconstants.EIGTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0  end
         else if  SecondKey=keyconstants.ELEVENTH then begin
           DelPrevChar:=true;
           Extension:=163;
           result:=168 end
         else  begin
           result:=0  end;
        end;
      P:
         begin
         If SecondKey=keyconstants.GEEZ then begin
           result:=0  end
         else if  SecondKey=keyconstants.KAEB then begin
                result:=62 end
         else if  SecondKey=keyconstants.SALES then  begin
                result:=35; end
         else if  SecondKey=keyconstants.RABE then begin
             DelPrevChar:=true;
             result:=176; end
         else if  SecondKey=keyconstants.HAMES then begin
              result:=134; end
         else if  SecondKey=keyconstants.SADES then begin
             DelPrevChar:=true;
             result:=80; end
         else if  SecondKey=keyconstants.SABATH then begin
             DelPrevChar:=true;
             result:=205; end
         else if  SecondKey=keyconstants.EIGTH then  begin
           result:=0  end
         else if  SecondKey=keyconstants.NINTH then begin
            result:=0 end
         else if  SecondKey=keyconstants.TENTH then begin
           result:=0 end
         else if  SecondKey=keyconstants.ELEVENTH then begin
            result:=163; end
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
      HA1:
       CurrMainKey:=117;
      LE:
       CurrMainKey:=108;
      HA2:
       CurrMainKey:=104;
      ME:
       CurrMainKey:=109;
      SE1:
       CurrMainKey:=99;
      RE:
       CurrMainKey:=114;
      SE2:
       CurrMainKey:=115;
      SHE:
       CurrMainKey:=93;
      QE:
       CurrMainKey:=113;
      KWA:
       CurrMainKey:=0;
      BE:
       CurrMainKey:=98;
      VE:
       CurrMainKey:=118;
      TE:
       CurrMainKey:=116;
      CHE:
       CurrMainKey:=91;
      HA3:
       CurrMainKey:=198;
      NE:
       CurrMainKey:=110;
      GNEE:
       CurrMainKey:=105;
      AA1:
       CurrMainKey:=97;
      KE:
       CurrMainKey:=107;
      HE:
       CurrMainKey:=96;
      WE:
       CurrMainKey:=119;
      AA2:
       CurrMainKey:=111;
      ZE:
       CurrMainKey:=122;
      GHE:
       CurrMainKey:=92;
      YE:
       CurrMainKey:=121;
      DE:
       CurrMainKey:=100;
      PPE:
       CurrMainKey:=47;
      JE:
       CurrMainKey:=106;
      GE:
       CurrMainKey:=103;
      GUA:
       CurrMainKey:=0;  // CHARACHTER NOT DEFINED IN FONT
      TEE:
       CurrMainKey:=101;
      CHEE:
       CurrMainKey:=120;
      TEA1:
       CurrMainKey:=59;
      TEA2:
       CurrMainKey:=39;
      FE:
       CurrMainKey:=102;
      P:
       CurrMainKey:=112;
      CTRL_BACKSPACE:
          CurrMainKey:=VK_BACKSPACE;
      CTRL_SPACE:
          CurrMainKey:=VK_SPACE;
      CTRL_ENTER:
          CurrMainKey:=VK_ENTER;
     CTRL_TAB:CurrMainkey:=VK_TAB;
       //NUMBERS PROCESSOR
      NUM_ZERO:CurrMainKey:=48;

      NUM_ONE:CurrMainKey:=49;
      NUM_ETH_HUNDRED:CurrMainKey:=255;
      NUM_ETH_TEN:CurrMainKey:=246;
      NUM_ETH_ONE:CurrMainKey:=237;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=0;
      NUM_ETH_TWENTY:CurrMainKey:=247;
      NUM_ETH_TWO:CurrMainKey:=238;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=248;
      NUM_ETH_THREE:CurrMainKey:=239;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=249;
      NUM_ETH_FOUR:CurrMainKey:=240;

      NUM_FIVE:CurrMainKey:=53;
      NUM_ETH_FIFTY:CurrMainKey:=250;
      NUM_ETH_FIVE:CurrMainKey:=241;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=251;
      NUM_ETH_SIX:CurrMainKey:=242;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=252;
      NUM_ETH_SEVEN:CurrMainKey:=243;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=253;
      NUM_ETH_EIGHT:CurrMainKey:=244;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=254;
      NUM_ETH_NINE:CurrMainKey:=245;
      //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=0;
      FULL_STOP_ETH:CurrMainKey:=0;

      COLON:CurrMainKey:=0;
      COLON_ETH:CurrMainKey:=0;

      COMMA:CurrMainKey:=44;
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
      DOUBLE_QUOTE:CurrMainKey:=0;//"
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
      EQUAL:CurrMainKey:=0;  //=
      PLUS:CurrMainKey:=43; //+
      SLASH:CurrMainKey:=0; //  /
      BACK_SLASH:CurrMainKey:=0; //   \
      LESS_THAN:CurrMainKey:=0;   //<
      GREATER_THAN:CurrMainKey:=0;//>
      QUESTION_MARK:CurrMainKey:=0;//?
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


