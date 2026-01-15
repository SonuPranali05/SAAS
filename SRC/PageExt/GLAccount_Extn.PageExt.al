pageextension 99900 GLAccount_Extn extends "G/L Account Card"
{
    layout
    {
        moveafter(Name; "Search Name")
        addafter("Account Type")
        {
            field("ZATCA CODE"; Rec."ZATCA CODE")
            {
                ApplicationArea = all;
            }
            field("Arabic Description"; Rec."Arabic Description")
            {
                ApplicationArea = all;
            }
        }
    }
    var chargeboolean: Boolean;
}
