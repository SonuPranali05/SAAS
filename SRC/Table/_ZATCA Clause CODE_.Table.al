Table 99909 "ZATCA Clause CODE"
{
    LookupPageID = "ZATCA Code";
    DrillDownPageID = "ZATCA Code";

    fields
    {
        field(1; "TaxCategoryID"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "TaxExemptionReasonCode"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; TaxExemptionReasonDescription; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; TaxBaseAmount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; TaxAmount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; TaxPercentage; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    KEYS
    {
        key(PK1; TaxCategoryID)
        {
            Clustered = true;
        }
    }
    FIELDGROUPS
    {
    }
}
