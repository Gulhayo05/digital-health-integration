Profile: DMEDMedication
Parent: UZCoreMedication
Id: dmed-medication
Title: "DMED Medication Profile"
Description: "Medicinal products from the Pharmaceutical Committee registry transferred from DMED Sklad."
* ^status = #draft
* ^experimental = true

* identifier[uzpharmBoxGroupID].value ^short = "uzpharminfo.uz box group ID"
* identifier[globalTradeItemID].value ^short = "GTIN of the package"

* doseForm from DMEDPrescriptionDoseFormVS (extensible)

* ingredient.strengthRatio.numerator from UnitOfPackageVS (extensible)
* ingredient.strengthRatio.denominator from UnitOfPackageVS (extensible)

Instance: example-dmed-medication-diclofenac
InstanceOf: DMEDMedication
Title: "Example DMED Medication - Diclofenac 75 mg/3 ml"
Description: "Example medication instance for Diclofenac 75 mg/3 ml solution for injection in ampoules."
Usage: #example

* status = #active

* identifier[uzpharmBoxGroupID].value = "48213"
* identifier[globalTradeItemID].value = "04780001234562"

* code
  * text = "ДИКЛОФЕНАК 75 мг/3 мл"
  * coding = $atc#M01AB05 "diclofenac"

* doseForm = DMEDPrescriptionDoseFormCS#51 "Раствор для инъекций"

* ingredient[0]
  * item.concept.text = "Диклофенак натрия"
  * strengthRatio
    * numerator = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampula"
    * numerator.value = 75
    * denominator = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampula"
    * denominator.value = 1

* marketingAuthorizationHolder = Reference(Organization/example-organization)
