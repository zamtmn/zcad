{
*****************************************************************************
*                                                                           *
*  This file is part of the ZCAD                                            *
*                                                                           *
*  See the file COPYING.txt, included in this distribution,                 *
*  for details about the copyright.                                         *
*                                                                           *
*  This program is distributed in the hope that it will be useful,          *
*  but WITHOUT ANY WARRANTY; without even the implied warranty of           *
*  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.                     *
*                                                                           *
*****************************************************************************
}
{
@author(Andrey Zubarev <zamtmn@yandex.ru>) 
}

unit uzcregzscript;
{$Codepage UTF8}
{$Mode delphi}{$H+}
{$INCLUDE zengineconfig.inc}

interface

uses
  SysUtils,uzbpaths,uzctranslations,
  uzsbVarmanDef,varman,UUnitManager,uzsbTypeDescriptors,UObjectDescriptor,
  USinonimDescriptor,UBaseTypeDescriptor,
  uzcLog,uzegeometrytypes,
  uzbUnits,uzbUnitsUtils,uzeTypes,uzeblockdef,
  uzeentabstracttext,uzecamera,
  uzccommandsabstract,uzccommandsimpl,uzepalette,
  gzctnrVectorTypes,uzctnrVectorBytes,uzctnrAlignedVectorBytes,
  uzctnrVectorPointers,uzcoimultiobjects,uzctnrVectorStrings,uzestylestables,
  uzeNamedObject,uzestylesdim,uzeStylesLineTypes,uzestylestexts,uzestyleslayers,
  uzgldrawerogl,uzgldrawergdi,
  uzcSysParams,
  uzcdevicebaseabstract,uzcdevicebase,uzcRegSysVars,Graphics,
  URecordDescriptor,uzcTypeDescriprors,uzcTypes,uzcgui2arrows,uzObjectInspectorManager,
  uzcExtdrSCHConnector,UGDBGraf;

implementation

procedure OnGDBaseObjectFieldModifyProc(PObj,PField:Pointer;PTypeDescriptor:PUserTypeDescriptor);
begin
  PGDBaseObject(PObj)^.FormatAfterFielfmod(PField,PTypeDescriptor);
end;

procedure OnCommandRTEdObjectFieldModifyProc(PObj,PField:Pointer;PTypeDescriptor:PUserTypeDescriptor);
begin
  PCommandRTEdObjectPlugin(PObj)^.FormatAfterFielfmod(PField,PTypeDescriptor);
end;

procedure _OnCreateSystemUnit(ptsu:PTUnit);
var
  utd:PUserTypeDescriptor;
  otd:PObjectDescriptor;
begin

  CreateAdditionalTypes;

  //TZeDimLessDescriptorObj.init('TZeDimLess',nil);
  //TZeAngleDegDescriptorObj.init('TZeAngleDeg',nil);
  //TZeAngleDescriptorObj.init('TZeAngle',nil);

  ptsu^.InterfaceTypes.AddTypeByRef(CalculatedStringDescriptor);

  ptsu^.InterfaceTypes.AddTypeByRef(TZeDimLessDescriptorObj);
  ptsu^.InterfaceTypes.AddTypeByRef(TZeAngleDegDescriptorObj);
  ptsu^.InterfaceTypes.AddTypeByRef(TZeAngleDescriptorObj);

  //AliasTzeXUnitsDescriptorOdj.init2(@FundamentalDoubleDescriptorObj,'TzeXUnits',nil);
  //AliasTzeYUnitsDescriptorOdj.init2(@FundamentalDoubleDescriptorObj,'TzeYUnits',nil);
  //AliasTzeZUnitsDescriptorOdj.init2(@FundamentalDoubleDescriptorObj,'TzeZUnits',nil);
  ptsu^.InterfaceTypes.AddTypeByRef(AliasTzeXUnitsDescriptorOdj);
  ptsu^.InterfaceTypes.AddTypeByRef(AliasTzeYUnitsDescriptorOdj);
  ptsu^.InterfaceTypes.AddTypeByRef(AliasTzeZUnitsDescriptorOdj);

  //GetterSetterIntegerDescriptor.init;
  //GetterSetterBooleanDescriptor.init;
  //GetterSetterTUsableIntegerDescriptor.init;
  //GetterSetterTColorDescriptor.init;
  ptsu^.InterfaceTypes.AddTypeByRef(GetterSetterIntegerDescriptor);
  ptsu^.InterfaceTypes.AddTypeByRef(GetterSetterBooleanDescriptor);
  ptsu^.InterfaceTypes.AddTypeByRef(GetterSetterTUsableIntegerDescriptor);
  ptsu^.InterfaceTypes.AddTypeByRef(GetterSetterTColorDescriptor);

  //CalculatedStringDescriptor.init;
  //ptsu^.InterfaceTypes.AddTypeByRef(CalculatedStringDescriptor);

  BaseTypesEndIndex:=ptsu^.InterfaceTypes.exttype.Count;

  utd:=ptsu^.RegisterType(TypeInfo(TzePoint2d),'TzePoint2d');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint2d),'PzePoint2d');

  utd:=ptsu^.RegisterType(TypeInfo(TzePoint2i),'TzePoint2i');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint2i),'PzePoint2i');

  utd:=ptsu^.RegisterType(TypeInfo(TzeVector3d),'TzeVector3d');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y','z'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzeVector3d),'PzeVector3d');

  utd:=ptsu^.RegisterType(TypeInfo(TzePoint3d),'TzePoint3d');
  ptsu^.SetTypeDesk2(utd,['x','y','z'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint3d),'PzePoint3d');


  utd:=ptsu^.RegisterType(TypeInfo(TzeVector4d),'TzeVector4d');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y','z','w'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint3d),'PzeVector4d');


  utd:=ptsu^.RegisterType(TypeInfo(TzeVector4s),'TzeVector4s');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y','z','w'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint3d),'PzeVector4s');

  utd:=ptsu^.RegisterType(TypeInfo(TzeVector4i),'TzeVector4i');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['x','y','z','w'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzePoint3d),'PzeVector4i');

  utd:=ptsu^.RegisterType(TypeInfo(TzeFrustum),'TzeFrustum');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['Right','Left','Down','Up','Near','Far'],
                           [FNProgram,FNUser]);

  utd:=ptsu^.RegisterType(TypeInfo(TzeMatrix4s),'TzeMatrix4s');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['l0','l1','l2','l3'],[FNProgram,FNUser]);

  utd:=ptsu^.RegisterType(TypeInfo(TzeMatrix4d),'TzeMatrix4d');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['l0','l1','l2','l3'],[FNProgram,FNUser]);

  utd:=ptsu^.RegisterType(TypeInfo(TzeMatrixType),'TzeMatrixType');

  Getmem(utd,sizeof(GDBSinonimDescriptor));
  PGDBSinonimDescriptor(utd).init('byte','TzeMatrixTypes',ptsu);
  ptsu^.InterfaceTypes.AddTypeByRef(utd^);

  utd:=ptsu^.RegisterType(TypeInfo(TzeTypedMatrix4d),'TzeTypedMatrix4d');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['mtr','t'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzeTypedMatrix4d),'PzeTypedMatrix4d');

  utd:=ptsu^.RegisterType(TypeInfo(TzeTypedMatrix4s),'TzeTypedMatrix4s');
  if utd<>nil then
    ptsu^.SetTypeDesk2(utd,['mtr','t'],[FNProgram,FNUser]);
  ptsu^.RegisterType(TypeInfo(PzeTypedMatrix4s),'PzeTypedMatrix4s');


  ptsu^.RegisterType(TypeInfo(PTZeDimLess),'PTZeDimLess');
  ptsu^.RegisterType(TypeInfo(PTZeAngleDeg),'PTZeAngleDeg');
  ptsu^.RegisterType(TypeInfo(PTZeAngle),'PTZeAngle');

  utd:=ptsu^.RegisterType(TypeInfo(TDimUnit),'TDimUnit');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DUScientific','DUDecimal','DUEngineering',
                            'DUArchitectural','DUFractional','DUSystem'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Scientific','Decimal','Engineering',
                            'Architectural','Fractional','System'],[FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TDimDSep),'TDimDSep');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DDSDot','DDSComma','DDSSpace'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Dot','Comma','Space'],[FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TLUnits),'TLUnits');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['LUScientific','LUDecimal','LUEngineering',
                            'LUArchitectural','LUFractional'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Scientific','Decimal','Engineering',
                            'Architectural','Fractional'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTLUnits),'PTLUnits');

  utd:=ptsu^.RegisterType(TypeInfo(TAUnits),'TAUnits');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['AUDecimalDegrees','AUDegreesMinutesSeconds',
                            'AUGradians','AURadians','AUSurveyorsUnits'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Decimal degrees','Degrees minutes seconds',
                            'Gradians','Radians','Surveyors units'],
                           [FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTAUnits),'PTAUnits');

  utd:=ptsu^.RegisterType(TypeInfo(TAngDir),'TAngDir');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['ADCounterClockwise','ADClockwise'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Counterclockwise','Clockwise'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTAngDir),'PTAngDir');

  utd:=ptsu^.RegisterType(TypeInfo(TUPrec),'TUPrec');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['UPrec0','UPrec1','UPrec2','UPrec3','UPrec4',
                            'UPrec5','UPrec6','UPrec7','UPrec8'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['0','0.0','0.00','0.000','0.0000','0.00000',
                            '0.000000','0.0000000','0.00000000'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTUPrec),'PTUPrec');

  utd:=ptsu^.RegisterType(TypeInfo(TUnitMode),'TUnitMode');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['UMWithSpaces','UMWithoutSpaces'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['With spaces','Without spaces'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTUnitMode),'PTUnitMode');

  utd:=ptsu^.RegisterType(TypeInfo(TzeUnitsFormat),'TzeUnitsFormat');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['abase','adir','aformat','aprec','uformat','uprec',
                            'umode','DeciminalSeparator','RemoveTrailingZeros'],
                           [FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TUPrec),'TInsUnits');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['IUUnspecified','IUInches','IUFeet','IUMiles',
      'IUMillimeters','IUCentimeters','IUMeters','IUKilometers','IUMicroinches',
      'IUMils','IUYards','IUAngstroms','IUNanometers','IUMicrons',
      'IUDecimeters','IUDekameters','IUHectometers','IUGigameters',
      'IUAstronomicalUnits','IULightYears','IUParsecs'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Unspecified','Inches','Feet','Miles',
      'Millimeters','Centimeters','Meters','Kilometers','Microinches',
      'Mils','Yards','Angstroms','Nanometers','Microns',
      'Decimeters','Dekameters','Hectometers','Gigameters',
      'AstronomicalUnits','LightYears','Parsecs'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTInsUnits),'PTInsUnits');

  utd:=ptsu^.RegisterType(TypeInfo(TVisActuality),'TVisActuality');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['VisibleActualy','InfrustumActualy'],
      [FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TCameraCounters),'TCameraCounters');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['totalobj','infrustum'],[FNProgram,FNUser]);
  end;

  ptsu^.RegisterType(TypeInfo(TActuality),'TActuality');
  ptsu^.RegisterType(TypeInfo(TDXFEntsInternalStringType),
    'TDXFEntsInternalStringType');

  utd:=ptsu^.RegisterType(TypeInfo(GDBCameraBaseProp),'GDBCameraBaseProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['point','look','ydir','xdir','zoom'],
      [FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TLayerControl),'TLayerControl');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Enabled','LayerName'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Enabled','Layer name'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTLayerControl),'PTLayerControl');

  utd:=ptsu^.RegisterType(TypeInfo(TIntegerOverrider),'TIntegerOverrider');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Enabled','Value'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Enabled','New value'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTIntegerOverrider),'PTIntegerOverrider');

  utd:=ptsu^.RegisterType(TypeInfo(THAlign),'THAlign');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['HALeft','HAMidle','HARight'],[FNProgram,FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTHAlign),'PTHAlign');

  utd:=ptsu^.RegisterType(TypeInfo(TVAlign),'TVAlign');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['VATop','VAMidle','VABottom'],[FNProgram,FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTVAlign),'PTVAlign');


  utd:=ptsu^.RegisterType(TypeInfo(TAlign),'TAlign');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TATop','TABottom','TALeft','TARight'],
                           [FNProgram,FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTAlign),'PTAlign');

  utd:=ptsu^.RegisterType(TypeInfo(TAppMode),'TAppMode');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TAMAllowDark','TAMForceDark','TAMForceLight'],
                           [FNProgram,FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTAppMode),'PTAppMode');

  utd:=ptsu^.RegisterType(TypeInfo(TGDBLineWeight),'TGDBLineWeight');
  ptsu^.RegisterType(TypeInfo(PTGDBLineWeight),'PTGDBLineWeight');

  utd:=ptsu^.RegisterType(TypeInfo(TGDBOSMode),'TGDBOSMode');
  ptsu^.RegisterType(TypeInfo(PTGDBOSMode),'PTGDBOSMode');

  utd:=ptsu^.RegisterType(TypeInfo(TGDB3StateBool),'TGDB3StateBool');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['T3SB_Fale','T3SB_True','T3SB_Default'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['False','True','Default'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PTGDB3StateBool),'PTGDB3StateBool');


  utd:=ptsu^.RegisterType(TypeInfo(TStringTreeType),'TStringTreeType');
  ptsu^.RegisterType(TypeInfo(PStringTreeType),'PStringTreeType');

  utd:=ptsu^.RegisterType(TypeInfo(TENTID),'TENTID');
  utd:=ptsu^.RegisterType(TypeInfo(TEentityRepresentation),
                          'TEentityRepresentation');
  utd:=ptsu^.RegisterType(TypeInfo(TEentityFunction),'TEentityFunction');

  utd:=ptsu^.RegisterType(TypeInfo(TOSnapModeControl),'TOSnapModeControl');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['On','Off','AsOwner'],[FNProgram]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TTextJustify),'TTextJustify');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['jstl','jstc','jstr',
                            'jsml','jsmc','jsmr',
                            'jsbl','jsbc','jsbr',
                            'jsbtl','jsbtc','jsbtr'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['TopLeft','TopCenter','TopRight',
                            'MiddleLeft','MiddleCenter','MiddleRight',
                            'BottomLeft','BottomCenter','BottomRight',
                            'Left','Center','Right'],[FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TZCCodePage),'TZCCodePage');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['ZCCPINVALID','ZCCP874','ZCCP932',
                            'ZCCP936','ZCCP949','ZCCP950',
                            'ZCCP1250','ZCCP1251','ZCCP1252',
                            'ZCCP1253','ZCCP1254','ZCCP1255',
                            'ZCCP1256','ZCCP1257','ZCCP1258'],[FNProgram]);
  end;
  ptsu^.RegisterType(TypeInfo(PTZCCodePage),'PTZCCodePage');


  utd:=ptsu^.RegisterType(TypeInfo(GDBSnap2D),'GDBSnap2D');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Base','Spacing'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Base','Spacing'],[FNUser]);
  end;
  ptsu^.RegisterType(TypeInfo(PGDBSnap2D),'PGDBSnap2D');

  utd:=ptsu^.RegisterType(TypeInfo(GDBPiece),'GDBPiece');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['lbegin','dir','lend'],[FNProgram,FNUser]);
  end;


  utd:=ptsu^.RegisterType(TypeInfo(TImageDegradation),'TImageDegradation');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['RD_ID_Enabled','RD_ID_CurrentDegradationFactor',
                            'RD_ID_MaxDegradationFactor',
                            'RD_ID_PrefferedRenderTime'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Enabled','Current degradation factor',
                            'Max degradation factor',
                            'Prefered rendertim'],[FNUser])
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TCalculatedString),'TCalculatedString');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['value','format'],[FNProgram]);
    registerRecTypeDescriptorOverrider(utd,@CalculatedStringDescriptor);
    utd.pSuperTypeDeskriptor:=@CalculatedStringDescriptor;
  end;
  ptsu^.RegisterType(TypeInfo(PTCalculatedString),'PTCalculatedString');

  utd:=ptsu^.RegisterType(TypeInfo(TDCableMountingMethod),
                                  'TDCableMountingMethod');

  ptsu^.RegisterType(TypeInfo(TColor),'TColor');
  ptsu^.RegisterType(TypeInfo(TColor),'PColor');


  utd:=ptsu^.RegisterType(TypeInfo(TGetterSetterInteger),'TGetterSetterInteger');
  if utd<>nil then begin
    utd.pSuperTypeDeskriptor:=@GetterSetterIntegerDescriptor;
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TGetterSetterBoolean),'TGetterSetterBoolean');
  if utd<>nil then begin
    utd.pSuperTypeDeskriptor:=@GetterSetterBooleanDescriptor;
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TGetterSetterTColor),'TGetterSetterTColor');
  if utd<>nil then begin
    utd.pSuperTypeDeskriptor:=@GetterSetterTColorDescriptor;
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TGetterSetterTUsableInteger),'TGetterSetterTUsableInteger');
  if utd<>nil then begin
    utd.pSuperTypeDeskriptor:=@GetterSetterTUsableIntegerDescriptor;
  end;
  //ptsu^.RegisterType(TypeInfo(TFaceTypedData),'TFaceTypedData');
  //ptsu^.RegisterType(TypeInfo(PTFaceTypedData),'PTFaceTypedData');

  ptsu^.RegisterType(TypeInfo(TFString),'TFString');
  //ptsu^.RegisterType(TypeInfo(PFString),'PFString');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBaseObject),TypeOf(GDBaseObject),'GDBaseObject',true);
  if otd<>nil then
    OIManager.AddOnFieldModifyProc(otd,OnGDBaseObjectFieldModifyProc);

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBBaseCamera),TypeOf(GDBBaseCamera),
                                        'GDBBaseCamera',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['modelMatrix','fovy','Counters','prop','anglx',
                            'angly','zmin','zmax','projMatrix','viewport',
                            'clip','frustum','obj_zmax','obj_zmin','DRAWNOTEND',
                            'DRAWCOUNT','POSCOUNT','VISCOUNT','CamCSOffset'],
                            [FNProgram,FNUser]);
    otd^.RegisterObject(TypeOf(GDBBaseCamera),@GDBBaseCamera.initnul);
    otd^.AddMetod('','initnul','',@GDBBaseCamera.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PGDBBaseCamera),'PGDBBaseCamera');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBObjCamera),TypeOf(GDBObjCamera),
                                        'GDBObjCamera',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['modelMatrixLCS','zminLCS','zmaxLCS','frustumLCS',
                            'clipLCS','projMatrixLCS','notuseLCS'],
                            [FNProgram,FNUser]);
    otd^.RegisterObject(TypeOf(GDBObjCamera),@GDBObjCamera.initnul);
    otd^.AddMetod('','initnul','',@GDBObjCamera.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PGDBObjCamera),'PGDBObjCamera');


  utd:=ptsu^.RegisterType(TypeInfo(TBlockType),'TBlockType');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['BT_Connector','BT_Unknown'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TBlockBorder),'TBlockBorder');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['BB_Owner','BB_Self','BB_Empty'],
                           [FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TBlockGroup),'TBlockGroup');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['BG_El_Device','BG_Unknown'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TBlockDesc),'TBlockDesc');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['BType','BBorder','BGroup'],[FNProgram,FNUser]);
  end;

  RegisterVarCategory('SUMMARY','Summary',@InterfaceTranslate);

  RegisterVarCategory('CABLE','Cable params',@InterfaceTranslate);
  RegisterVarCategory('DEVICE','Device params',@InterfaceTranslate);
  RegisterVarCategory('OBJFUNC','Function:object',@InterfaceTranslate);
  RegisterVarCategory('NMO','Name',@InterfaceTranslate);

  RegisterVarCategory('SLCABAGEN1','Подключение №1',@InterfaceTranslate);
  RegisterVarCategory('deverrors','Ошибки выполнения',@InterfaceTranslate);
  RegisterVarCategory('DB','Data base',@InterfaceTranslate);
  RegisterVarCategory('GC','Group connection',@InterfaceTranslate);
  RegisterVarCategory('LENGTH','Length params',@InterfaceTranslate);
  RegisterVarCategory('OTHER','Other',@InterfaceTranslate);
  RegisterVarCategory('BTY','Blockdef params',@InterfaceTranslate);
  RegisterVarCategory('EL','El(deprecated)',@InterfaceTranslate);
  RegisterVarCategory('UNITPARAM','Measured parameter',@InterfaceTranslate);
  RegisterVarCategory('DESC','Description',@InterfaceTranslate);

  RegisterVarCategory('CENTER','Center',@InterfaceTranslate);
  RegisterVarCategory('START','Start',@InterfaceTranslate);
  RegisterVarCategory('END','End',@InterfaceTranslate);
  RegisterVarCategory('DELTA','Delta',@InterfaceTranslate);
  RegisterVarCategory('INSERT','Insert',@InterfaceTranslate);
  RegisterVarCategory('NORMAL','Normal',@InterfaceTranslate);
  RegisterVarCategory('SCALE','Scale',@InterfaceTranslate);

  RegisterVarCategory('ENTID','ENTID',@InterfaceTranslate);
  RegisterVarCategory('INSTRUMENT','INSTRUMENT',@InterfaceTranslate);

  RegisterVarCategory('RPRTSRC','RPRTSRC',@InterfaceTranslate);
  RegisterVarCategory('RPRTFLTR','RPRTFLTR',@InterfaceTranslate);
  RegisterVarCategory('RPRTBUILD','RPRTBUILD',@InterfaceTranslate);


  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandObjectDef),
                                  TypeOf(CommandObjectDef),
                                        'CommandObjectDef',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['CommandName','CommandString','savemousemode',
                            'mouseclic','dyn','overlay','CStartAttrEnableAttr',
                            'CStartAttrDisableAttr','CEndActionAttr','pdwg',
                            'pcontext','NotUseCommandLine','IData'],
                            [FNProgram,FNUser]);
    ptsu^.SetAttrs(otd,[[fldaHidden],[fldaHidden],[fldaHidden],[fldaHidden],
                        [fldaHidden],[fldaHidden],[fldaHidden],[fldaHidden],
                        [fldaHidden],[fldaHidden],[fldaHidden],[fldaHidden],
                        [fldaHidden]]);
  end;
  ptsu^.RegisterType(TypeInfo(PCommandObjectDef),'PCommandObjectDef');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandFastObjectDef),
                                  TypeOf(CommandFastObjectDef),
                                        'CommandFastObjectDef',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['UndoTop'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(otd,[[fldaHidden]]);
  end;
  //ptsu^.RegisterType(TypeInfo(PCommandFastObjectDef),'PCommandFastObjectDef');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandRTEdObjectDef),
                                  TypeOf(CommandRTEdObjectDef),
                                        'CommandRTEdObjectDef',true);
  if otd<>nil then begin
  end;
  ptsu^.RegisterType(TypeInfo(PCommandRTEdObjectDef),'PCommandRTEdObjectDef');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandFastObjectPlugin),
                                  TypeOf(CommandFastObjectPlugin),
                                        'CommandFastObjectPlugin',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['onCommandStart'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(otd,[[fldaHidden]]);
  end;
  ptsu^.RegisterType(TypeInfo(PCommandFastObjectPlugin),
                     'PCommandFastObjectPlugin');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandRTEdObject),TypeOf(CommandRTEdObject),
    'CommandRTEdObject',true);
  if otd<>nil then begin
    OIManager.AddOnFieldModifyProc(otd,OnCommandRTEdObjectFieldModifyProc);
    ptsu^.SetTypeDesk2(otd,['saveosmode','commanddata','ShowParams'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(otd,[[fldaHidden],[],[fldaHidden]]);
  end;
  ptsu^.RegisterType(TypeInfo(PCommandRTEdObject),'PCommandRTEdObject');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CommandRTEdObjectPlugin),TypeOf(CommandRTEdObjectPlugin),
    'CommandRTEdObjectPlugin',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['onCommandStart','onCommandEnd','onCommandCancel',
                            'onFormat','onBeforeClick','onAfterClick',
                            'onHelpGeometryDraw','onCommandContinue'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(otd,[[fldaHidden],[fldaHidden],[fldaHidden],[fldaHidden],
                        [fldaHidden],[fldaHidden],[fldaHidden],[fldaHidden]]);
  end;
  ptsu^.RegisterType(TypeInfo(PCommandRTEdObjectPlugin),
                             'PCommandRTEdObjectPlugin');

  utd:=ptsu^.RegisterType(TypeInfo(TOSMode),'TOSMode');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['kosm_inspoint','kosm_endpoint','kosm_midpoint',
                            'kosm_3','kosm_4','kosm_center','kosm_quadrant',
                            'kosm_point','kosm_intersection',
                            'kosm_perpendicular','kosm_tangent','kosm_nearest',
                            'kosm_apparentintersection','kosm_parallel'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Insertion','Endpoint','Midpoint',
                            '1/3','1/4','Center','Quadrant',
                            'Point','Intersection',
                            'Perpendicular','Tangent','Nearest',
                            'Apparent intersection','Parallel'],[FNUser])
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TTraceAngle),'TTraceAngle');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TTA90','TTA45','TTA30'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['90 deg','45 deg','30 deg'],[FNUser])
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TTraceMode),'TTraceMode');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Angle','ZAxis'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Angle','Z Axis'],[FNUser])
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(TOSModeEditor),TypeOf(TOSModeEditor),
                                        'TOSModeEditor',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Snap','Trace'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TRGB),'TRGB');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['r','g','b','a'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Red','Green','Blue','Alpha'],[FNUser])
  end;
  ptsu^.RegisterType(TypeInfo(PTRGB),'PTRGB');

  utd:=ptsu^.RegisterType(TypeInfo(TDXFCOLOR),'TDXFCOLOR');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['RGB','name'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Color','Name'],[FNUser])
  end;
  ptsu^.RegisterType(TypeInfo(PTDXFCOLOR),'PTDXFCOLOR');

  utd:=ptsu^.RegisterType(TypeInfo(TGDBPaletteColor),'TGDBPaletteColor');
  utd:=ptsu^.RegisterType(TypeInfo(PTGDBPaletteColor),'PTGDBPaletteColor');

  utd:=ptsu^.RegisterType(TypeInfo(TArrayIndex),'TArrayIndex');
  utd:=ptsu^.RegisterType(TypeInfo(PTArrayIndex),'PTArrayIndex');

  otd:=ptsu^.RegisterObjectType(TypeInfo(TZAbsVector),TypeOf(TZAbsVector),
                                        'TZAbsVector',true);
  ptsu^.RegisterType(TypeInfo(PZAbsVector),'PZAbsVector');

  otd:=ptsu^.RegisterObjectType(TypeInfo(TZctnrVectorBytes),
                                  TypeOf(TZctnrVectorBytes));
  otd:=ptsu^.RegisterObjectType(TypeInfo(TZctnrAlignedVectorBytes),
                                  TypeOf(TZctnrAlignedVectorBytes),
                                        'TZctnrAlignedVectorBytes',true);

  //utd:=ptsu^.RegisterType(TypeInfo(TInVectorAddr),'TInVectorAddr');

  //utd:=ptsu^.RegisterType(TypeInfo(itrec),'itrec');

  //otd:=ptsu^.RegisterObjectType(TypeInfo(varmanagerdef),TypeOf(varmanagerdef),
  //                                      'varmanagerdef',true);

  otd:=ptsu^.RegisterObjectType(TypeInfo(TvarDescArray),TypeOf(TvarDescArray));
  otd:=ptsu^.RegisterObjectType(TypeInfo(varmanager),TypeOf(varmanager));

  otd:=ptsu^.RegisterObjectType(TypeInfo(TZctnrVectorPointer),
                                  TypeOf(TZctnrVectorPointer),
                                        'TZctnrVectorPointer');
  if otd<>nil then begin
    otd^.AddMetod('','done','',@TZctnrVectorPointer.done,[mm_constructor]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(TSimpleUnit),TypeOf(TSimpleUnit));


  utd:=ptsu^.RegisterType(TypeInfo(TVariableProcessSelector),
                                  'TVariableProcessSelector');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['VPS_OnlyThisEnts','VPS_OnlyRelatedEnts',
                            'VPS_AllEnts','VPS_AllEntsSeparated'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Only this ents','Only related ents','All ents',
                            'All ents separated'],[FNUser])
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(TZctnrVectorStrings),
                                  TypeOf(TZctnrVectorStrings));
  if otd<>nil then begin
    otd^.AddMetod('','done','',@TZctnrVectorStrings.done,[mm_constructor]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TEnumData),'TEnumData');
  utd:=ptsu^.RegisterType(TypeInfo(PTEnumData),'PTEnumData');
  utd:=ptsu^.RegisterType(TypeInfo(TEnumDataWithOtherStrings),
                                  'TEnumDataWithOtherStrings');
  utd:=ptsu^.RegisterType(TypeInfo(PTEnumDataWithOtherStrings),
                                  'PTEnumDataWithOtherStrings');
  utd:=ptsu^.RegisterType(TypeInfo(TEnumDataWithOtherPointers),
                                  'TEnumDataWithOtherPointers');
  utd:=ptsu^.RegisterType(TypeInfo(PTEnumDataWithOtherPointers),
                                  'PTEnumDataWithOtherPointers');

  utd:=ptsu^.RegisterType(TypeInfo(TArrowStyleData),'TArrowStyleData');
  if utd<>nil then
    registerRecTypeDescriptorOverrider(utd,@GDBEnumDataDescriptorObj);

  utd:=ptsu^.RegisterType(TypeInfo(TMSPrimitiveDetector),
                                  'TMSPrimitiveDetector');
  if utd<>nil then
    registerRecTypeDescriptorOverrider(utd,@GDBEnumDataDescriptorObj);
  utd:=ptsu^.RegisterType(TypeInfo(TMSBlockNamesDetector),
                                  'TMSBlockNamesDetector');
  utd:=ptsu^.RegisterType(TypeInfo(TMSTextsStylesDetector),
                                  'TMSTextsStylesDetector');
  utd:=ptsu^.RegisterType(TypeInfo(TMSEntsLayersDetector),
                                  'TMSEntsLayersDetector');
  utd:=ptsu^.RegisterType(TypeInfo(TMSEntsLinetypesDetector),
                                  'TMSEntsLinetypesDetector');
  utd:=ptsu^.RegisterType(TypeInfo(TMSEntsExtendersDetector),
                                  'TMSEntsExtendersDetector');

  otd:=ptsu^.RegisterObjectType(TypeInfo(TMSEditor),TypeOf(TMSEditor),
                                        'TMSEditor',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['TxtEntType','VariableProcessSelector',
                            'RelatedVariablesUnit','VariablesUnit',
                            'ExtendersUnit','GeneralUnit','GeometryUnit',
                            'MiscUnit','SummaryUnit','ObjIDVector',
                            'ObjID2Counter','ObjIDWithExtenderCounter',
                            'SavezeUnitsFormat'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(otd,['Process primitives','Process variables',
                            'Related variables','Variables',
                            'Extenders','General','Geometry',
                            'Misc','Summary','ObjIDVector',
                            'ObjID2Counter','ObjIDWithExtenderCounter',
                            'SavezeUnitsFormat'],
                           [FNUser]);
    ptsu^.SetAttrs(otd,[[],[],
                        [],[],
                        [],[],[],
                        [],[],[fldaHidden],
                        [fldaHidden],[fldaHidden],
                        [fldaHidden]]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBNamedObject),TypeOf(GDBNamedObject),
                                        'GDBNamedObject',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Name'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TTableCellJustify),'TTableCellJustify');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['jcl','jcc','jcr'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['TopLeft','TopCenter','TopRight'],[FNUser])
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTGDBTableCellStyle),'PTGDBTableCellStyle');

  utd:=ptsu^.RegisterType(TypeInfo(TGDBTableCellStyle),'TGDBTableCellStyle');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Width','TextWidth','CF'],[FNProgram,FNUser]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBCellFormatArray),
                                  TypeOf(GDBCellFormatArray),
                                        'GDBCellFormatArray',true);


  otd:=ptsu^.RegisterObjectType(TypeInfo(TGDBTableStyle),
                                  TypeOf(TGDBTableStyle),
                                        'TGDBTableStyle',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['rowheight','textheight',
                            'tblformat','HeadBlockName'],
                           [FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTGDBTableStyle),'PTGDBTableStyle');

  utd:=ptsu^.RegisterType(TypeInfo(GDBTextStyleProp),'GDBTextStyleProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['size','oblique','wfactor'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PGDBTextStyleProp),'PGDBTextStyleProp');

  utd:=ptsu^.RegisterType(TypeInfo(PGDBTextStyleObjInsp),
                                  'PGDBTextStyleObjInsp');
  utd:=ptsu^.RegisterType(TypeInfo(PPGDBTextStyleObjInsp),
                                  'PPGDBTextStyleObjInsp');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBTextStyle),TypeOf(GDBTextStyle),
                                        'GDBTextStyle',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['FontFile','FontFamily',
                            'pfont','prop','UsedInLTYPE'],
                           [FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PGDBTextStyle),'PGDBTextStyle');


  utd:=ptsu^.RegisterType(TypeInfo(TLTMode),'TLTMode');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TLTContinous','TLTByLayer','TLTByBlock',
                            'TLTLineType'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TDashInfo),'TDashInfo');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TDIDash','TDIText','TDIShape'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTDashInfo),'PTDashInfo');

  utd:=ptsu^.RegisterType(TypeInfo(TOuterDashInfo),'TOuterDashInfo');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TODIUnknown','TODIShape','TODIPoint',
                            'TODILine','TODIBlank'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TAngleDir),'TAngleDir');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TACAbs','TACRel','TACUpRight'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(shxprop),'shxprop');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Height','Angle','X','Y','AD','PStyle',
                            'PstyleIsHandle'],[FNProgram,FNUser]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(BasicSHXDashProp),
                                  TypeOf(BasicSHXDashProp),
                                        'BasicSHXDashProp',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['param'],[FNProgram,FNUser]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(TextProp),TypeOf(TextProp),
                                        'TextProp',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Text','Style','txtL','txtH'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTextProp),'PTextProp');

  otd:=ptsu^.RegisterObjectType(TypeInfo(ShapeProp),TypeOf(ShapeProp),
                                        'ShapeProp',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['SymbolName','FontName','Psymbol'],
                           [FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PShapeProp),'PShapeProp');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBDashInfoArray),
                                  TypeOf(GDBDashInfoArray),
                                        'GDBDashInfoArray',true);
  if otd<>nil then begin
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(TStrokesArray),
                                  TypeOf(TStrokesArray),'TStrokesArray',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['LengthFact'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTStrokesArray),'PTStrokesArray');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBShapePropArray),
                                  TypeOf(GDBShapePropArray),
                                        'GDBShapePropArray',true);
  if otd<>nil then begin
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBTextPropArray),
                                  TypeOf(GDBTextPropArray),
                                        'GDBTextPropArray',true);
  if otd<>nil then begin
  end;

  utd:=ptsu^.RegisterType(TypeInfo(PGDBLtypePropObjInsp),
                                  'PGDBLtypePropObjInsp');
  utd:=ptsu^.RegisterType(TypeInfo(PPGDBLtypePropObjInsp),
                                  'PPGDBLtypePropObjInsp');

  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBLtypeProp),TypeOf(GDBLtypeProp),
                                        'GDBLtypeProp',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['LengthDXF','h','Mode','FirstStroke','LastStroke',
                            'WithoutLines','dasharray','strokesarray',
                            'shapearray','Textarray','desk'],
                           [FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PGDBLtypeProp),'PGDBLtypeProp');

  utd:=ptsu^.RegisterType(TypeInfo(TDimTextVertPosition),
                                  'TDimTextVertPosition');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DTVPCenters','DTVPAbove','DTVPOutside',
                            'DTVPJIS','DTVPBellov'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TArrowStyle),'TArrowStyle');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TSClosedFilled','TSClosedBlank','TSClosed',
                            'TSDot','TSArchitecturalTick','TSOblique',
                            'TSOpen','TSOriginIndicator','TSOriginIndicator2',
                            'TSRightAngle','TSOpen30','TSDotSmall','TSDotBlank',
                            'TSDotSmallBlank','TSBox','TSBoxFilled',
                            'TSDatumTriangle','TSDatumtTriangleFilled',
                            'TSIntegral','TSUserDef'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,[GetArrowStyleName(TSClosedFilled),
                            GetArrowStyleName(TSClosedBlank),
                            GetArrowStyleName(TSClosed),
                            GetArrowStyleName(TSDot),
                            GetArrowStyleName(TSArchitecturalTick),
                            GetArrowStyleName(TSOblique),
                            GetArrowStyleName(TSOpen),
                            GetArrowStyleName(TSOriginIndicator),
                            GetArrowStyleName(TSOriginIndicator2),
                            GetArrowStyleName(TSRightAngle),
                            GetArrowStyleName(TSOpen30),
                            GetArrowStyleName(TSDotSmall),
                            GetArrowStyleName(TSDotBlank),
                            GetArrowStyleName(TSDotSmallBlank),
                            GetArrowStyleName(TSBox),
                            GetArrowStyleName(TSBoxFilled),
                            GetArrowStyleName(TSDatumTriangle),
                            GetArrowStyleName(TSDatumtTriangleFilled),
                            GetArrowStyleName(TSIntegral),
                            GetArrowStyleName(TSUserDef)],[FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(TDimTextVertPosition),
                                  'TDimTextVertPosition');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DTMMoveDimLine','DTMCreateLeader','DTMnothung'],
                       [FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TDimStyleDXFLoadingData),
                                  'TDimStyleDXFLoadingData');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TextStyleName','DIMBLK1handle','DIMBLK2handle',
                            'DIMLDRBLKhandle'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTDimStyleDXFLoadingData),
                                  'PTDimStyleDXFLoadingData');

  utd:=ptsu^.RegisterType(TypeInfo(TGDBDimLinesProp),'TGDBDimLinesProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DIMEXE','DIMEXO','DIMLWE',
                            'DIMCLRE','DIMLTEX1','DIMLTEX2',
                            'DIMDLE','DIMCEN','DIMLWD',
                            'DIMCLRD','DIMLTYPE'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TGDBDimArrowsProp),'TGDBDimArrowsProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DIMASZ','DIMBLK1','DIMBLK2',
                            'DIMLDRBLK'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TGDBDimTextProp),'TGDBDimTextProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DIMTXT','DIMTIH','DIMTOH',
                            'DIMTAD','DIMGAP','DIMTXSTY',
                            'DIMCLRT'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TGDBDimPlacingProp),'TGDBDimPlacingProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DIMTMOVE'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TGDBDimUnitsProp),'TGDBDimUnitsProp');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['DIMLFAC','DIMLUNIT','DIMDEC',
                            'DIMDSEP','DIMRND','DIMPOST',
                            'DIMSCALE','DIMSCALE'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(PGDBDimStyleObjInsp),
                                  'PGDBDimStyleObjInsp');
  utd:=ptsu^.RegisterType(TypeInfo(PPGDBDimStyleObjInsp),
                                  'PPGDBDimStyleObjInsp');


  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBDimStyle),TypeOf(GDBDimStyle),
                                        'GDBDimStyle',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Lines','Arrows','Text','Placing','Units',
                            'PDXFLoadingData'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PGDBDimStyle),'PGDBDimStyle');


  utd:=ptsu^.RegisterType(TypeInfo(PGDBLayerPropObjInsp),
                                  'PGDBLayerPropObjInsp');
  utd:=ptsu^.RegisterType(TypeInfo(PPGDBLayerPropObjInsp),
                                  'PPGDBLayerPropObjInsp');


  otd:=ptsu^.RegisterObjectType(TypeInfo(GDBLayerProp),TypeOf(GDBLayerProp),
                                        'GDBLayerProp',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['color','lineweight','LT','_on','_lock','_print',
                            'desk'],[FNProgram,FNUser]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PGDBLayerProp),'PGDBLayerProp');

  utd:=ptsu^.RegisterType(TypeInfo(TGLVersion),'TGLVersion');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['GLV_1_0','GLV_1_2','GLV_1_3','GLV_1_5','GLV_2_0',
                            'GLV_2_1','GLV_3_0','GLV_3_1','GLV_3_2','GLV_3_3',
                            'GLV_4_0','GLV_4_3'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TOpenglData),'TOpenglData');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['RD_DraverVersion','RD_Renderer','RD_DriverVersion',
                            'RD_Extensions','RD_Vendor','RD_UseStencil',
                            'RD_Light','RD_LineSmooth','RD_VSync','RD_MaxWidth',
                            'RD_MaxLineWidth','RD_MaxPointSize'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Draver version','Device','Driver version',
                            'Extensions','Vendor','Use STENCIL buffer',
                            'Light','Line smoothing','VSync','Max width',
                            'Max line width','Max point size'],
                           [FNUser]);
    ptsu^.SetAttrs(utd,[[fldaReadOnly],[fldaReadOnly],[fldaReadOnly],
                        [fldaReadOnly],[fldaReadOnly],[],
                        [],[],[],[fldaReadOnly],
                        [fldaReadOnly],[fldaReadOnly]]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(PTOpenglData),'PTOpenglData');

  utd:=ptsu^.RegisterType(TypeInfo(TGDIPrimitivesCounter),
                                  'TGDIPrimitivesCounter');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Lines','Triangles','Quads','Points','ZGLSymbols',
                            'SystemSymbols'],[FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TTextRenderingType),'TTextRenderingType');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['TRT_System','TRT_ZGL','TRT_Both'],
                           [FNProgram,FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TGDIData),'TGDIData');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['RD_TextRendering','RD_DrawDebugGeometry',
                            'DebugCounter','RD_Renderer','RD_Version'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(utd,[[],[],[],[fldaReadOnly],[fldaReadOnly]]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PTGDIData),'PTGDIData');



  utd:=ptsu^.RegisterType(TypeInfo(TmyFileVersionInfo),'TmyFileVersionInfo');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['Major','Minor','Micro','Release','CommitsAfter',
                            'AbbreviatedName','VersionString',
                            'ShortVersionString'],
                           [FNProgram,FNUser]);
    ptsu^.SetAttrs(utd,[[fldaReadOnly],[fldaReadOnly],[fldaReadOnly],
                        [fldaReadOnly],[fldaReadOnly],[fldaReadOnly],
                        [fldaReadOnly],[fldaReadOnly]]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TZCSavedParams),'TZCSavedParams');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['UniqueInstance','NoSplash','NoLoadLayout',
                            'UpdatePO','MemProfiling','LangOverride',
                            'DictionariesPath','LastAutoSaveFile',
                            'PreferredDistribPath'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Unique instance','No splash screen','No load layout',
                            'Update PO file','Internal memory profiler','Language override',
                            'Dictionaries path','Last autosave file',
                            'Path to distributive'],
                           [FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TZCNotSavedParams),'TZCNotSavedParams');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['ScreenX','ScreenY','OtherInstanceRun',
                            'PreloadedFile','Ver','DefaultHeight'],
                           [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Screen X','Screen Y','Other instance run',
                            'Preloaded file','Version','Default controls height'],
                           [FNUser]);
    ptsu^.SetAttrs(utd,[[fldaReadOnly],[fldaReadOnly],[fldaReadOnly],
                        [fldaReadOnly],[fldaReadOnly],[fldaReadOnly]]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TZCSysParams),'TZCSysParams');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['saved','notsaved'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['Saved params','Not saved params'],[FNUser]);
    ptsu^.SetAttrs(utd,[[],[fldaReadOnly]]);
  end;
  utd:=ptsu^.RegisterType(TypeInfo(PZCSysParams),'PZCSysParams');

  utd:=ptsu^.RegisterType(TypeInfo(TOborudCategory),'TOborudCategory');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['_misc','_elapp','_ppkop','_detsmokesl','_kables'],
                       [FNProgram]);
    ptsu^.SetTypeDesk2(utd,['**Разное','**Электроаппараты',
                            '**Приборы приемноконтрольные ОПС',
                            '**Извещатель дымовой шлейфовый',
                            '**Кабельная продукция'],[FNUser]);
  end;

  utd:=ptsu^.RegisterType(TypeInfo(TEdIzm),'TEdIzm');
  if utd<>nil then begin
    ptsu^.SetTypeDesk2(utd,['_sht','_m'],[FNProgram]);
    ptsu^.SetTypeDesk2(utd,['**шт.','**м'],[FNUser]);
  end;

  otd:=ptsu^.RegisterObjectType(TypeInfo(DbBaseObject),TypeOf(DbBaseObject),
                                        'DbBaseObject',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Category','Group','Position','NameShort','Name',
                            'NameFull','Description','ID','Standard','OKP',
                            'EdIzm','Manufacturer','TreeCoord','PartNumber'],
                            [FNProgram]);
    ptsu^.SetTypeDesk2(otd,['**Категория','**Группа','**Позиция','**Короткое название','**Название',
                            '**Полное название','**Описание','**Идентификатор','**Технический документ','**Код ОКП',
                            '**Ед. изм.','**Производитель','**Позиция в дереве БД','**Каталожный номер'],
                            [FNUser]);
    otd^.RegisterObject(TypeOf(DbBaseObject),@DbBaseObject.initnul);
    otd^.AddMetod('','initnul','',@DbBaseObject.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PDbBaseObject),'PDbBaseObject');

  otd:=ptsu^.RegisterObjectType(TypeInfo(DeviceDbBaseObject),
                                  TypeOf(DeviceDbBaseObject),
                                        'DeviceDbBaseObject',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['UID','NameShortTemplate','NameTemplate',
                            'NameFullTemplate','UIDTemplate','Variants'],
                            [FNProgram]);
    ptsu^.SetTypeDesk2(otd,['**Уникальный идентификатор',
                            '**Формат короткого названия',
                            '**Формат названия',
                            '**Формат полного названия',
                            '**Формат уникального идентификатора',
                            '**Варианты'],
                            [FNUser]);
    otd^.RegisterObject(TypeOf(DeviceDbBaseObject),@DeviceDbBaseObject.initnul);
    otd^.AddMetod('','initnul','',@DeviceDbBaseObject.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PDeviceDbBaseObject),'PDeviceDbBaseObject');

  otd:=ptsu^.RegisterObjectType(TypeInfo(ElDeviceBaseObject),
                                  TypeOf(ElDeviceBaseObject),
                                        'ElDeviceBaseObject',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['Pins'],[FNProgram]);
    ptsu^.SetTypeDesk2(otd,['**Клеммы'],[FNUser]);
    otd^.RegisterObject(TypeOf(ElDeviceBaseObject),@ElDeviceBaseObject.initnul);
    otd^.AddMetod('','initnul','',@ElDeviceBaseObject.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PElDeviceBaseObject),
                             'PElDeviceBaseObject');

  otd:=ptsu^.RegisterObjectType(TypeInfo(CableDeviceBaseObject),
                                  TypeOf(CableDeviceBaseObject),
                                        'CableDeviceBaseObject',true);
  if otd<>nil then begin
    ptsu^.SetTypeDesk2(otd,['CoreCrossSection','NumberOfCores','OuterDiameter',
                            'DDT'],[FNProgram]);
    ptsu^.SetTypeDesk2(otd,['**Сечение жилы','**Количество жил','**Наружный диаметр',
                            '**ДТТ'],[FNUser]);
    otd^.RegisterObject(TypeOf(CableDeviceBaseObject),
                        @CableDeviceBaseObject.initnul);
    otd^.AddMetod('','initnul','',@CableDeviceBaseObject.initnul,[mm_constructor]);
  end;
  ptsu^.RegisterType(TypeInfo(PCableDeviceBaseObject),'PCableDeviceBaseObject');

  ptsu^.RegisterType(TypeInfo(TLinkType),'TLinkType');

  utd:=ptsu^.RegisterType(TypeInfo(TConnectorType),'TConnectorType');
  ptsu^.SetTypeDesk2(utd,['CTInfo','CTPin','CTSetter'],[FNUser,FNProgram]);

  utd:=ptsu^.RegisterType(TypeInfo(TNetTypeHandle),'TNetTypeHandle');

  RegSysVars(ptsu);
end;

initialization
  OnCreateSystemUnit:=_OnCreateSystemUnit;
  units.CreateExtenalSystemVariable(SysVarUnit,SysVarN,GetSupportPaths,
    expandpath('$(DistribPath)/rtl/system.pas'),InterfaceTranslate,
    'ShowHiddenFieldInObjInsp','Boolean',@debugShowHiddenFieldInObjInsp);

finalization
  ProgramLog.LogOutFormatStr(clUFin,[{$INCLUDE %FILE%}],LM_Info,UnitsFinalizeLMId);
end.
