use cha_milo_entities

SELECT 
   [Family].[EntityID] AS 'EntityID',
   [Family].[FamilySize] AS 'FamilySize',
   [Family].[FullName] AS 'Family.FullName',
   [Family].[GrossIncome] AS 'GrossIncome',

   CASE 
   WHEN [Unit].[IDofUnit] BETWEEN '120601' and '120800' THEN 'Cromwell'
   WHEN [Unit].[IDofUnit] BETWEEN '290001' and '290275' THEN 'Villages'
   WHEN [Unit].[IDofUnit] BETWEEN '320001' and '320057' THEN 'Oaks at Camden'
   WHEN [Unit].[IDofUnit] BETWEEN '350001' and '350048' THEN 'Maple Hills'
   WHEN [Family].[ProgramCode] in ('LIPH') AND [Unit].[AmpName] in ('Boynton','Cromwell','College Hill','Emma Wheeler','Fairmount','Mary Walker Towers','East Lake','Gateway','Emerald Villages','Mary Walker','Dogwood Apartments','Greenwood Terrace, LLC.')  THEN [Unit].[AmpName]
   WHEN [Family].[ProgramCode] in ('S8') THEN [FamilyMember].[ZIP]
   ELSE 'Pennrose' END AS 'Location',

  [Unit].[IDofUnit] AS 'IDofUnit' ,

   CASE 
   WHEN [Family].[FamilySize] = '1' AND [Family].[GrossIncome] > '20070' THEN 'Over'
   WHEN [Family].[FamilySize] = '2' AND [Family].[GrossIncome] > '22920' THEN 'Over'
   WHEN [Family].[FamilySize] = '3' AND [Family].[GrossIncome] > '25800' THEN 'Over'
   WHEN [Family].[FamilySize] = '4' AND [Family].[GrossIncome] > '28650' THEN 'Over'
   WHEN [Family].[FamilySize] = '5' AND [Family].[GrossIncome] > '30930' THEN 'Over'
   WHEN [Family].[FamilySize] = '6' AND [Family].[GrossIncome] > '33240' THEN 'Over'
   WHEN [Family].[FamilySize] = '7' AND [Family].[GrossIncome] > '35550' THEN 'Over'
   WHEN [Family].[FamilySize] = '8' AND [Family].[GrossIncome] > '37830' THEN 'Over'
   ELSE 'Under' END AS '30%',

   CASE 
   WHEN [Family].[FamilySize] = '1' AND [Family].[GrossIncome] > '33450' THEN 'Over'
   WHEN [Family].[FamilySize] = '2' AND [Family].[GrossIncome] > '38200' THEN 'Over'
   WHEN [Family].[FamilySize] = '3' AND [Family].[GrossIncome] > '43000' THEN 'Over'
   WHEN [Family].[FamilySize] = '4' AND [Family].[GrossIncome] > '47750' THEN 'Over'
   WHEN [Family].[FamilySize] = '5' AND [Family].[GrossIncome] > '51600' THEN 'Over'
   WHEN [Family].[FamilySize] = '6' AND [Family].[GrossIncome] > '55400' THEN 'Over'
   WHEN [Family].[FamilySize] = '7' AND [Family].[GrossIncome] > '59250' THEN 'Over'
   WHEN [Family].[FamilySize] = '8' AND [Family].[GrossIncome] > '63050' THEN 'Over'
   ELSE 'Under' END AS '50%',

   CASE 
   WHEN [Family].[FamilySize] = '1' AND [Family].[GrossIncome] > '40140' THEN 'Over'
   WHEN [Family].[FamilySize] = '2' AND [Family].[GrossIncome] > '45840' THEN 'Over'
   WHEN [Family].[FamilySize] = '3' AND [Family].[GrossIncome] > '51600' THEN 'Over'
   WHEN [Family].[FamilySize] = '4' AND [Family].[GrossIncome] > '57300' THEN 'Over'
   WHEN [Family].[FamilySize] = '5' AND [Family].[GrossIncome] > '61920' THEN 'Over'
   WHEN [Family].[FamilySize] = '6' AND [Family].[GrossIncome] > '66480' THEN 'Over'
   WHEN [Family].[FamilySize] = '7' AND [Family].[GrossIncome] > '71100' THEN 'Over'
   WHEN [Family].[FamilySize] = '8' AND [Family].[GrossIncome] > '75660' THEN 'Over'
   ELSE 'Under' END AS '60%',

   CASE 
   WHEN [Family].[FamilySize] = '1' AND [Family].[GrossIncome] > '53500' THEN 'Over'
   WHEN [Family].[FamilySize] = '2' AND [Family].[GrossIncome] > '61150' THEN 'Over'
   WHEN [Family].[FamilySize] = '3' AND [Family].[GrossIncome] > '68800' THEN 'Over'
   WHEN [Family].[FamilySize] = '4' AND [Family].[GrossIncome] > '76400' THEN 'Over'
   WHEN [Family].[FamilySize] = '5' AND [Family].[GrossIncome] > '82550' THEN 'Over'
   WHEN [Family].[FamilySize] = '6' AND [Family].[GrossIncome] > '88650' THEN 'Over'
   WHEN [Family].[FamilySize] = '7' AND [Family].[GrossIncome] > '94750' THEN 'Over'
   WHEN [Family].[FamilySize] = '8' AND [Family].[GrossIncome] > '1000850' THEN 'Over'
   ELSE 'Under' END AS '80%'

FROM [HistoricalUnitFamily]

LEFT JOIN [Family] as [Family]
   ON [HistoricalUnitFamily].[fkFamily] = [Family].[FamilyID]

LEFT JOIN [FamilyMember] as [FamilyMember]
   ON [FamilyMember].[fkFamily] = [Family].[FamilyID] 

LEFT JOIN [Unit] as [Unit]
   ON [HistoricalUnitFamily].[fkUnit] = [Unit].[UnitID]

WHERE [Family].[ProgramCode] = 'LIPH'
AND [Family].[IsCurrentlyHoused] = '1'
AND [FamilyMember].[Relation] = 'Head'