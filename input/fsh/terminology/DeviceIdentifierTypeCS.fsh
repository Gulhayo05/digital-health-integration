CodeSystem: DeviceIdentifierTypeCS
Id: device-identifier-type-cs
Title: "Device identifier type"
Description: "Types of device inventory numbers that have no HL7 v2 table 0203 identifier type, used to tell the inventory number slices of the JihozMed Device profile apart"
* insert OriginalCodeSystemDraft(device-identifier-type-cs)

* #devid-0001-00001 "JihozMed inventar raqami"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Инвентарный номер JihozMed"
  * ^designation[+].language = #en
  * ^designation[=].value = "JihozMed inventory number"

* #devid-0001-00002 "UzASBO inventar raqami"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Инвентарный номер UzASBO"
  * ^designation[+].language = #en
  * ^designation[=].value = "UzASBO inventory number"
