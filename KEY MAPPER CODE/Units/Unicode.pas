unit Unicode;

interface
 function GetMainKey(var MainKey:longint;var OtherChar:Boolean):Longint;
 function GetSecondary(var MainKey :longint;var SecondKey:longint):Longint;
 function DeletePreviousChar:Boolean;
 function HasExtension:LongInt;
 function GetLastMainKey:integer;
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
     CurrentIndex:=0;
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
           result:=4609;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4610;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4611;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4612;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4613;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4614;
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
           result:=4617;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
            DelPrevChar:=true;
             result:=4618;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4619;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4620;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4621;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4622;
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
           DelPrevChar:=true;
           result:=4623;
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
           result:=4625;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4626;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4627;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4628;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4629;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4630;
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
           DelPrevChar:=true;
           result:=4631;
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
           result:=4633;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4634;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4635;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4636;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4637;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4638;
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
           DelPrevChar:=true;
           result:=4639;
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
           result:=4641
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4642;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4643;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4644;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4645;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4646;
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
           DelPrevChar:=true;
           result:=4647;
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
             result:=4649;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
            // Extension:=252;
             result:=4650;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4651;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=4652;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4653;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4654;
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
           DelPrevChar:=true;
           result:=4655;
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
           result:=4657;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4658;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4659;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4660;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4661;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4662;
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
           DelPrevChar:=true;
           result:=4663;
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
           result:=4665;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4666;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4667;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
              DelPrevChar:=true;
              result:=4668;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4669;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4670;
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
           DelPrevChar:=true;
           result:=4671;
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
           result:=4673;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4674;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4675;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4676;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4677;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4678;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4680
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4682
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4685
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           DelPrevChar:=true;
           result:=4683
          end
         else
          begin
           DelPrevChar:=true;
           result:=4684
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
           result:=4689
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=4690;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4691;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=4692;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4693;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4694;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4696
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4698
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4701
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           DelPrevChar:=true;
           result:=4699
          end
         else
          begin
           DelPrevChar:=true;
           result:=4700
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
           result:=4705
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            // DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4706;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4707;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4708;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4709;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4710;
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
           DelPrevChar:=true;
           result:=4711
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
           result:=4713
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             //DelPrevChar:=true;
             DelPrevChar:=true;
             result:=4714;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4715;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            DelPrevChar:=true;
             result:=4716;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4717;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4718;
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
           DelPrevChar:=true;
           result:=4719;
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
           result:=4721
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4722;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4723;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4724;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4725;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4726;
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
           DelPrevChar:=true;
           result:=4727;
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
           result:=4729
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=4730;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4731;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
               result:=4732;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4733;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4734;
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
           DelPrevChar:=true;
           result:=4735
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
           result:=4737
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4738;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4739;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4740;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4741;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4742;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4744
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4746
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4749
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           DelPrevChar:=true;
           result:=4747
          end
         else
          begin
           DelPrevChar:=true;
           result:=4748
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
           result:=4753
          end
         else if  SecondKey=keyconstants.SALES then
           begin
            DelPrevChar:=true;
             result:=4754;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
            DelPrevChar:=true;
             result:=4755;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4756;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4757;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4758;   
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
           DelPrevChar:=true;
           result:=4759;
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
           result:=4761;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4762;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4763;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4764;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4765;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4766;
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
           DelPrevChar:=true;
           result:=4767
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
           result:=4769
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4770;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4771;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4772;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4773;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4774;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4775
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
           result:=4777
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4778;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4779;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4780;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4781;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4782;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4784
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4786
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4789
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           DelPrevChar:=true;
           result:=4787
          end
         else
          begin
           DelPrevChar:=true;
           result:=4788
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
           result:=4793
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4794;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4795;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4796;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4797;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4798;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
           DelPrevChar:=true;
           result:=4800
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4802
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4805
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
           DelPrevChar:=true;
           result:=4803
          end
         else
          begin
           DelPrevChar:=true;
           result:=4804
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
           result:=4809
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4810;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4811;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4812;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4813;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4814;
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
           result:=4817
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4818;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4819;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            result:=4820;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4821;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4822;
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
           result:=4825
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4826;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4827;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4828;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4829;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4830;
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
           DelPrevChar:=true;
           result:=4831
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
           result:=4833;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=4834;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4835;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=4836;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4837;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4838;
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
           DelPrevChar:=true;
           result:=4839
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
           result:=4841;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4842;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4843;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4844;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4845;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
              DelPrevChar:=true;
              result:=4846;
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
           result:=4849;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;

             result:=4850;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4851;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=4852;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4853;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4854;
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
           DelPrevChar:=true;
           result:=4855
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
           result:=4913
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4914;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4915;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4916;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4917;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4918;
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
           DelPrevChar:=true;
           result:=4919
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
             result:=4865;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4866;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4867;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=4868;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4869;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4870;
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
           DelPrevChar:=true;
           result:=4871;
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
           result:=4873
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4874;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4875;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             result:=4876;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4877;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4878;
           end
         else if  SecondKey=keyconstants.EIGTH then
           begin
            DelPrevChar:=true;
           result:=4880
           end
         else if  SecondKey=keyconstants.NINTH then
           begin
            DelPrevChar:=true;
            result:=4882
           end
         else if  SecondKey=keyconstants.TENTH then
          begin
           DelPrevChar:=true;
           result:=4885
          end
         else if  SecondKey=keyconstants.ELEVENTH then
          begin
          DelPrevChar:=true;
           result:=4883
          end
         else
          begin
          DelPrevChar:=true;
           result:=4884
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
           result:=4889;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
           DelPrevChar:=true;
             result:=4890;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4891;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
            DelPrevChar:=true;
             result:=4892;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4893;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4894;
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
           result:=4897;
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             result:=4898;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4899;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
           DelPrevChar:=true;
             result:=4900;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4901;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
              result:=4902;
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
           DelPrevChar:=true;
           result:=4903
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
           result:=4905
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=4906;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4907;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=4908;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4909;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4910;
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
           DelPrevChar:=true;
           result:=4911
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
           result:=4921
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=4922;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4923;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
              result:=4924;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4925;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4926;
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
           DelPrevChar:=true;
           result:=4927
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
           result:=4929
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
              result:=4930;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4931;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
              result:=4932;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4933;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4934;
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
           DelPrevChar:=true;
           result:=4927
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
           result:=4937
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
             //Extension:=252;
             result:=4938;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4939;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
             //Extension:=253;
             result:=4940;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4941;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4942;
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
           DelPrevChar:=true;
           result:=4943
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
           result:=4945
          end
         else if  SecondKey=keyconstants.SALES then
           begin
             DelPrevChar:=true;
            // Extension:=252;
             result:=4946;
           end
         else if  SecondKey=keyconstants.RABE then
           begin
             DelPrevChar:=true;
             result:=4947;
            end
         else if  SecondKey=keyconstants.HAMES then
           begin
             DelPrevChar:=true;
            // Extension:=253;
             result:=4948;
           end
         else if  SecondKey=keyconstants.SADES then
           begin
             DelPrevChar:=true;
             result:=4949;
           end
         else if  SecondKey=keyconstants.SABATH then
           begin
             DelPrevChar:=true;
             result:=4950;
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
          DelPrevChar:=true;
           result:=4951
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
   if (otherChar=true) then
    begin
     Result:=0;
     CurrMainKey:=0;
      CurrentIndex:=0;
    end
   else
    begin

    case MainKey of
      0: begin CurrMainKey:=0;
        CurrentIndex:=0;
         end;
      HA1: begin

       CurrMainKey:=4608;
       CurrentIndex:=HA1;
        end;
      LE: begin
        CurrMainKey:=4616;
        CurrentIndex:=LE;
        end;
      HA2: BEGIN
       CurrMainKey:=4624;
       CurrentIndex:=HA2;
       end;
      ME: begin
       CurrMainKey:=4632;
       CurrentIndex:=ME;
       end;
      SE1:  begin
       CurrMainKey:=4640;
       CurrentIndex:=SE1;
       end;
      RE: begin
       CurrMainKey:=4648;
       CurrentIndex:=RE;
       end;
      SE2: begin
       CurrMainKey:=4656;
       CurrentIndex:=SE2;
       end;
      SHE:begin
       CurrMainKey:=4664;
       CurrentIndex:=SHE;
       end;
      QE: begin
       CurrMainKey:=4672;
       CurrentIndex:=QE;
       end;
      KWA:begin
       CurrMainKey:=4688;
       CurrentIndex:=KWA;
       end;
      BE:begin
       CurrMainKey:=4704;
       CurrentIndex:=BE;
       end;
      VE:begin
       CurrMainKey:=4712;
       CurrentIndex:=VE;
       end;
      TE: begin
       CurrMainKey:=4720;
       CurrentIndex:=TE;
       end;
      CHE: begin
       CurrMainKey:=4728;
       CurrentIndex:=CHE;
       end;
      HA3:begin
       CurrMainKey:=4736;
       CurrentIndex:=HA3;
       end;
      NE:begin
       CurrMainKey:=4752;
       CurrentIndex:=NE;
       end;
      GNEE: begin
       CurrMainKey:=4760;
       CurrentIndex:=GNEE;
       end;
      AA1: begin
       CurrMainKey:=4768;
       CurrentIndex:=AA1;
       end;
      KE:begin
       CurrMainKey:=4776;
       CurrentIndex:=KE;
       end;
      HE:begin
       CurrMainKey:=4792;
       CurrentIndex:=HE;
       end;
      WE:begin
       CurrMainKey:=4808;
       CurrentIndex:=WE;
       end;
      AA2:
       begin
       CurrMainKey:=4816;
       CurrentIndex:=AA2;
       end;
      ZE:begin
       CurrMainKey:=4824;
       CurrentIndex:=ZE;
       end;
      GHE: begin
       CurrMainKey:=4832;
       CurrentIndex:=GHE;
       end;
      YE: begin
       CurrMainKey:=4840;
       CurrentIndex:=YE;
       end;
      DE: begin
       CurrMainKey:=4848;
       CurrentIndex:=DE;
       end;
      PPE:begin
       CurrMainKey:=4912;
       CurrentIndex:=PPE;
       end;
      JE:begin
       CurrMainKey:=4864;
       CurrentIndex:=JE;
       end;
      GE:begin
       CurrMainKey:=4872;
       CurrentIndex:=GE;
       end;
      GUA:begin
       CurrMainKey:=4888;
       CurrentIndex:=GUA;
       end;
      TEE:begin
       CurrMainKey:=4896;
       CurrentIndex:=TEE;
       end;
      CHEE:begin
       CurrMainKey:=4904;
       CurrentIndex:=CHEE;
       end;
      TEA1:begin
       CurrMainKey:=4920;
       CurrentIndex:=TEA1;
       end;
      TEA2:begin
       CurrMainKey:=4928;
       CurrentIndex:=TEA2;
       end;
      FE: begin
       CurrMainKey:=4936;
       CurrentIndex:=FE;
       end;
      P:begin
       CurrMainKey:=4944;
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
      NUM_ETH_HUNDRED:CurrMainKey:=4987;
      NUM_ETH_TEN:CurrMainKey:=4978;
      NUM_ETH_ONE:CurrMainKey:=4969;

      NUM_TWO:CurrMainKey:=50;
      NUM_ETH_THOUSAND:CurrMainKey:=4988;
      NUM_ETH_TWENTY:CurrMainKey:=4979;
      NUM_ETH_TWO:CurrMainKey:=4970;

      NUM_THREE:CurrMainKey:=51;
      NUM_ETH_THIRTY:CurrMainKey:=4980;
      NUM_ETH_THREE:CurrMainKey:=4971;

      NUM_FOUR:CurrMainKey:=52;
      NUM_ETH_FOURTY:CurrMainKey:=4981;
      NUM_ETH_FOUR:CurrMainKey:=4972;

      NUM_FIVE:CurrMainKey:=53;
      NUM_ETH_FIFTY:CurrMainKey:=4982;
      NUM_ETH_FIVE:CurrMainKey:=4973;

      NUM_SIX:CurrMainKey:=54;
      NUM_ETH_SIXTY:CurrMainKey:=4983;
      NUM_ETH_SIX:CurrMainKey:=4974;

      NUM_SEVEN:CurrMainKey:=55;
      NUM_ETH_SEVENTY:CurrMainKey:=4984;
      NUM_ETH_SEVEN:CurrMainKey:=4975;

      NUM_EIGHT:CurrMainKey:=56;
      NUM_ETH_EIGHTY:CurrMainKey:=4985;
      NUM_ETH_EIGHT:CurrMainKey:=4976;

      NUM_NINE:CurrMainKey:=57;
      NUM_ETH_NINTY:CurrMainKey:=4986;
      NUM_ETH_NINE:CurrMainKey:=4977;
         //SPECIAL CHARACTERS TRANSLATOR
      FULL_STOP:CurrMainKey:=46;
      FULL_STOP_ETH:CurrMainKey:=4962;

      COLON:CurrMainKey:=58;
      COLON_ETH:CurrMainKey:=4965;

      COMMA:CurrMainKey:=44;
      COMMA_ETH:CurrMainKey:=4963;

      SEMI_COLON:CurrMainKey:=59;
      SEMI_COLON_ETH:CurrMainKey:=4964;

      DASH:CurrMainKey:=45;
      DASH_ETH:CurrMainKey:=4966;

      EXCLAMATION:CurrMainKey:=33;
      EXCLAMATION_ETH:CurrMainKey:=0;

      QUESTION_MARK_ETH:CurrMainKey:=4967;
      PARAGRAPH_SEPARATOR_ETH:CurrMainKey:=4968;
      WORD_SEPARATOR_ETH:CurrMainKey:=4961;

      SINGLE_QUOTE:CurrMainKey:=39;//'
      DOUBLE_QUOTE:CurrMainKey:=34;//"
      CURLY_BRACKET_LEFT:CurrMainKey:=123;//{
      CURLY_BRACKET_RIGHT:CurrMainKey:=125;//}
      BRACKET_LEFT:CurrMainKey:=91;   //[
      BRACKET_RIGHT:CurrMainKey:=93;  //]
      BRACE_LEFT:CurrMainKey:=40;    //(
      BRACE_RIGHT:CurrMainKey:=41;//)
      TILDE:CurrMainKey:=126; //~
      SBL_AT:CurrMainKey:=64; // @
      SHARP:CurrMainKey:=35; //#
      DOLLAR:CurrMainKey:=36;//$
      PERCENT:CurrMainKey:=37;//%
      CAP:CurrMainKey:=94; //^
      AMPERSAND:CurrMainKey:=38; //&
      STAR:CurrMainKey:=42;  //*
      UNDER_SCORE:CurrMainKey:=95; //_
      EQUAL:CurrMainKey:=61;  //=
      PLUS:CurrMainKey:=43; //+
      SLASH:CurrMainKey:=47; //  /
      BACK_SLASH:CurrMainKey:=92; //   \
      LESS_THAN:CurrMainKey:=60;   //<
      GREATER_THAN:CurrMainKey:=62;//>
      QUESTION_MARK:CurrMainKey:=63;//?
      DIAGONAL_QUOTE:CurrMainKey:=96;//`
      BAR:CurrMainKey:=124;//|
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
