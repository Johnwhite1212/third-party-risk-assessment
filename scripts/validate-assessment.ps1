$ErrorActionPreference = "Stop"

$Passed = 0
$Failed = 0

function Test-Check {
    param(
        [string]$Name,
        [bool]$Condition
    )

    if ($Condition) {
        Write-Host "[PASS] $Name" -ForegroundColor Green
        $script:Passed++
    }
    else {
        Write-Host "[FAIL] $Name" -ForegroundColor Red
        $script:Failed++
    }
}

function Get-RiskRating {
    param([int]$Score)

    if ($Score -le 4) { return "Low" }
    if ($Score -le 9) { return "Moderate" }
    if ($Score -le 16) { return "High" }
    return "Critical"
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " THIRD-PARTY RISK ASSESSMENT VALIDATION" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$RequiredFiles = @(
    ".\data\vendor-inventory.csv",
    ".\assessments\vendor-risk-assessments.csv",
    ".\assessments\vendor-security-questionnaire.csv",
    ".\assessments\evidence-tracker.csv",
    ".\assessments\vendor-risk-register.csv",
    ".\assessments\vendor-control-assessment.csv",
    ".\assessments\vendor-remediation-plan.csv",
    ".\docs\vendor-due-diligence-report.md",
    ".\docs\vendor-risk-management-policy.md",
    ".\docs\executive-summary.md",
    ".\docs\risk-scoring-methodology.md"
)

foreach ($File in $RequiredFiles) {
    Test-Check "Required file exists: $File" (Test-Path $File)
}

$Vendors = Import-Csv ".\data\vendor-inventory.csv"
$Assessments = Import-Csv ".\assessments\vendor-risk-assessments.csv"
$Questions = Import-Csv ".\assessments\vendor-security-questionnaire.csv"
$Evidence = Import-Csv ".\assessments\evidence-tracker.csv"
$Risks = Import-Csv ".\assessments\vendor-risk-register.csv"
$Controls = Import-Csv ".\assessments\vendor-control-assessment.csv"
$Remediation = Import-Csv ".\assessments\vendor-remediation-plan.csv"

Test-Check "Exactly 5 vendors recorded" ($Vendors.Count -eq 5)
Test-Check "Exactly 5 vendor assessments recorded" ($Assessments.Count -eq 5)
Test-Check "Exactly 20 questionnaire questions recorded" ($Questions.Count -eq 20)
Test-Check "Exactly 25 evidence requests recorded" ($Evidence.Count -eq 25)
Test-Check "Exactly 12 vendor risks recorded" ($Risks.Count -eq 12)
Test-Check "Exactly 25 controls recorded" ($Controls.Count -eq 25)
Test-Check "Exactly 12 remediation actions recorded" ($Remediation.Count -eq 12)

$VendorIDs = @($Vendors | ForEach-Object { $_.'Vendor ID' })

$UniqueVendorIDs = @($VendorIDs | Select-Object -Unique)

Test-Check "Vendor IDs are unique" ($VendorIDs.Count -eq $UniqueVendorIDs.Count)

$ValidVendorIDs = @{}
foreach ($ID in $VendorIDs) {
    $ValidVendorIDs[$ID] = $true
}

$InvalidReferences = 0

foreach ($Collection in @($Assessments,$Questions,$Evidence,$Risks,$Controls,$Remediation)) {
    foreach ($Record in $Collection) {
        if (-not $ValidVendorIDs.ContainsKey($Record.'Vendor ID')) {
            $InvalidReferences++
        }
    }
}

Test-Check "All vendor references are valid" ($InvalidReferences -eq 0)

$InvalidAssessmentScores = 0

foreach ($Assessment in $Assessments) {
    $InherentScore = [int]$Assessment.'Inherent Likelihood' * [int]$Assessment.'Inherent Impact'
    $ResidualScore = [int]$Assessment.'Residual Likelihood' * [int]$Assessment.'Residual Impact'

    if (
        $InherentScore -ne [int]$Assessment.'Inherent Risk Score' -or
        $ResidualScore -ne [int]$Assessment.'Residual Risk Score' -or
        (Get-RiskRating $InherentScore) -ne $Assessment.'Inherent Risk Rating' -or
        (Get-RiskRating $ResidualScore) -ne $Assessment.'Residual Risk Rating'
    ) {
        $InvalidAssessmentScores++
    }
}

Test-Check "All vendor assessment risk calculations are valid" ($InvalidAssessmentScores -eq 0)

$InvalidRiskScores = 0

foreach ($Risk in $Risks) {
    $ExpectedScore = [int]$Risk.Likelihood * [int]$Risk.Impact

    if (
        $ExpectedScore -ne [int]$Risk.'Risk Score' -or
        (Get-RiskRating $ExpectedScore) -ne $Risk.'Risk Rating'
    ) {
        $InvalidRiskScores++
    }
}

Test-Check "All vendor risk register calculations are valid" ($InvalidRiskScores -eq 0)

$RiskIDs = @($Risks | ForEach-Object { $_.'Risk ID' })
$InvalidRiskReferences = 0

foreach ($Action in $Remediation) {
    if ($Action.'Related Risk ID' -notin $RiskIDs) {
        $InvalidRiskReferences++
    }
}

Test-Check "All remediation risk references are valid" ($InvalidRiskReferences -eq 0)

$EvidenceIDs = @($Evidence | ForEach-Object { $_.'Evidence ID' })
$InvalidEvidenceReferences = 0

foreach ($Control in $Controls) {
    if ($Control.'Evidence Reference' -notin $EvidenceIDs) {
        $InvalidEvidenceReferences++
    }
}

Test-Check "All control evidence references are valid" ($InvalidEvidenceReferences -eq 0)

$DuplicateEvidenceIDs = @($EvidenceIDs | Group-Object | Where-Object Count -gt 1).Count
$DuplicateRiskIDs = @($RiskIDs | Group-Object | Where-Object Count -gt 1).Count
$ControlIDs = @($Controls | ForEach-Object { $_.'Control ID' })
$DuplicateControlIDs = @($ControlIDs | Group-Object | Where-Object Count -gt 1).Count
$RemediationIDs = @($Remediation | ForEach-Object { $_.'Remediation ID' })
$DuplicateRemediationIDs = @($RemediationIDs | Group-Object | Where-Object Count -gt 1).Count

Test-Check "Evidence IDs are unique" ($DuplicateEvidenceIDs -eq 0)
Test-Check "Risk IDs are unique" ($DuplicateRiskIDs -eq 0)
Test-Check "Control IDs are unique" ($DuplicateControlIDs -eq 0)
Test-Check "Remediation IDs are unique" ($DuplicateRemediationIDs -eq 0)

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " VALIDATION RESULTS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Checks Passed: $Passed" -ForegroundColor Green
Write-Host "Checks Failed: $Failed" -ForegroundColor Red

if ($Failed -eq 0) {
    Write-Host "`nALL VALIDATION CHECKS PASSED" -ForegroundColor Green
}
else {
    Write-Host "`nVALIDATION ISSUES REQUIRE REVIEW" -ForegroundColor Red
}

Write-Host "========================================`n" -ForegroundColor Cyan
