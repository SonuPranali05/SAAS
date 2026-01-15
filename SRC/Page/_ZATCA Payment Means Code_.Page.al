page 99914 "ZATCA Payment Means Code"
{
    ApplicationArea = All;
    Caption = 'ZATCA Payment Means Code';
    PageType = List;
    SourceTable = "ZATCA Payment Means Code";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Name; Rec.BCPaymentMode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BC Payment Means Mode field.';
                }
                field("ZATCA Code"; Rec."ZATCA Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of ZATCA Code field.';
                }
                field("ZATCA Code Description"; Rec."ZATCA Code Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of ZATCA Code Description field.';
                }
                field(DefaultWhenBlank; Rec.DefaultWhenBlank)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of ZATCA Code when Payment Mode is blank in the invoices/credit memo';
                }
            }
        }
    }
}
