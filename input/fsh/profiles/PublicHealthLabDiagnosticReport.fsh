Profile: PublicHealthLabDiagnosticReport
Parent: UZCoreDiagnosticReport
Id: public-health-lab-diagnosticreport
Title: "Public Health Laboratory DiagnosticReport"
Description: "Report of one laboratory of the LIS SES on the samples of one sampling act: the result of each sample with its indicators and the conclusion of the public health doctor."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains reportNumber 1..1 MS
* identifier[reportNumber]
  * ^short = "Report number in the LIS SES, such as 247-26"
  * system 1..1 MS
  * system = $sanitary-lab-report-number
  * value 1..1 MS
* basedOn 0..* MS
* basedOn only Reference(PublicHealthLabServiceRequest)
* basedOn ^short = "Sampling act"
* status MS
* status ^short = "final once the public health doctor confirms; a confirmed result is not corrected in the LIS SES"
* category 2..* MS
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $diagnostic-report-service-category#LAB
* category contains researchType 1..1 MS
* category[researchType] from PublicHealthResearchTypeVS (required)
* category[researchType] ^short = "What the laboratory examines: food, air, soil or water"
* code MS
* code from PublicHealthLabReportTypeVS (extensible)
* code ^short = "Report type of the LIS SES journal template for water, air, soil or food, with the journal template name in text"
* code.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object: the LIS SES sends the object address in display; the PHR manager adds the Location reference"
* subject.display MS
* effective[x] only dateTime
* effective[x] MS
* effective[x] ^short = "When the samples were taken"
* issued 1..1 MS
* issued ^short = "When the public health doctor confirmed the report"
* performer 1..* MS
* performer only Reference(UZCoreOrganization)
* performer ^short = "SES laboratory that did the examination"
* resultsInterpreter 1..* MS
* resultsInterpreter only Reference(UZCorePractitionerRole)
* resultsInterpreter ^short = "Public health doctor who confirmed the results"
* specimen 1..* MS
* specimen ^short = "Every sample of the act that the laboratory examined"
* specimen only Reference(PublicHealthLabSpecimen)
* result 1..* MS
* result only Reference(PublicHealthLabResultObservation)
* result ^short = "One result per sample, with each indicator as a component"
* conclusion MS
* conclusion ^short = "Conclusion of the public health doctor"
* note MS
* note ^short = "Examination conditions and the document the test method is based on"
