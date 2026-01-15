pageextension 99903 PostCode_Ext extends "Post Codes"
{
    layout
    {
        addafter(City)
        {
            field("City Arabic"; Rec."City Arabic")
            {
                ApplicationArea = all;
                ShowMandatory = true;
            }
            field("KSA Postal Code"; Rec."KSA Postal Code")
            {
                ApplicationArea = ALL;
                ShowMandatory = true;
            }
        }
    }
}
