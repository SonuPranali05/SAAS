pageextension 50011 "GL Account Card SATS" extends "G/L Account Card"
{
    layout
    {
        addafter("No.")
        {
            field("Charge Codes"; Rec."Charge Codes")
            {
                ApplicationArea = All;
                Caption = 'Charge Code';
                ToolTip = 'Specifies the value of the Charge Code';
            }
        }
    }
}
