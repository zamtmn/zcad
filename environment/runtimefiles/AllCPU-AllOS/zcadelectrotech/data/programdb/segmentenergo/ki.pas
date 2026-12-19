subunit devicebase;
interface
uses system;
type
     TSegmentEnergoKI485EVngLS_WCS=(_01_2_60(*'1x2х0.6'*),
                   _02_2_60(*'2x2х0.6'*),
                   _03_2_60(*'3x2х0.6'*),
                   _04_2_60(*'4x2х0.6'*),
                   _05_2_60(*'5x2х0.6'*),
                   _06_2_60(*'6x2х0.6'*),
                   _07_2_60(*'7x2х0.6'*),
                   _08_2_60(*'8x2х0.6'*),
                   _09_2_60(*'9x2х0.6'*),
                   _10_2_60(*'10x2х0.6'*)
      );
    TSegmentEnergoKI485EVngLS=packed object(CableDeviceBaseObject)
                Wire_Count_Section_DESC:TSegmentEnergoKI485EVngLS_WCS;
           end;
var
   _EQ_SegmentEnergoKI485EVngLS:TSegmentEnergoKI485EVngLS;
implementation
begin
     _EQ_SegmentEnergoKI485EVngLS.initnul;

     _EQ_SegmentEnergoKI485EVngLS.Category:=_kables;
     _EQ_SegmentEnergoKI485EVngLS.Group:=_cables;
     _EQ_SegmentEnergoKI485EVngLS.EdIzm:=_m;
     _EQ_SegmentEnergoKI485EVngLS.ID:='SegmentEnergoKI485EVngLS';
     _EQ_SegmentEnergoKI485EVngLS.Standard:='ТУ 27.32.13-006-37572599-2018';
     _EQ_SegmentEnergoKI485EVngLS.OKP:='';
     _EQ_SegmentEnergoKI485EVngLS.Manufacturer:='ООО «СегментЭнерго» г.Москва';
     _EQ_SegmentEnergoKI485EVngLS.Description:='Кабели симметричные, для промышленного интерфейса RS-485. Групповой прокладки, экранированный и с низким дымо- и газовыделением продуктов горения. Температура эксплуатации −50 … +70 °С';

     _EQ_SegmentEnergoKI485EVngLS.NameShortTemplate:='СегментКИ-485 ЭВнг(А)-LS %%[Wire_Count_Section_DESC]';
     _EQ_SegmentEnergoKI485EVngLS.NameTemplate:='Кабели симметричный СегментКИ-485 ЭВнг(А)-LS %%[Wire_Count_Section_DESC]';
     _EQ_SegmentEnergoKI485EVngLS.UIDTemplate:='%%[ID]-%%[Wire_Count_Section_DESC]';
     _EQ_SegmentEnergoKI485EVngLS.NameFullTemplate:='Кабель симметричный для передачи сигналов в системах связанных с интерфейсом RS-485 в соответствии со стандартами ИСО/МЭК 8482, EIA RS-485(TIA/EIA-485-A), номинальное напряжение 300 В переменного тока частотой до 1 МГц, сечением %%[Wire_Count_Section_DESC]';

     _EQ_SegmentEnergoKI485EVngLS.Wire_Count_Section_DESC:=_01_2_60;

     _EQ_SegmentEnergoKI485EVngLS.TreeCoord:='BP_СегментЭнерго_Кабели связи_КИ-485 ЭВнг(А)-LS|BC_Кабельная продукция_связи_КИ-485 ЭВнг(А)-LS(СегментЭнерго)';

     _EQ_SegmentEnergoKI485EVngLS.format;
end.