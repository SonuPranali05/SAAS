page 99913 "ZATCA Clause Code List"
{
    ApplicationArea = All;
    Caption = 'ZATCA Clause Code';
    PageType = List;
    SourceTable = "ZATCA Clause CODE";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(TaxCategoryID; Rec.TaxCategoryID)
                {
                    ApplicationArea = All;
                }
                field("VAT Clause Code"; Rec.TaxExemptionReasonCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Clause Code field.';
                }
                field(Description; Rec.TaxExemptionReasonDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(TaxBaseAmount; Rec.TaxBaseAmount)
                {
                    ApplicationArea = All;
                }
                field(TaxAmount; Rec.TaxAmount)
                {
                    ApplicationArea = All;
                }
                field(TaxPercentage; Rec.TaxPercentage)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
