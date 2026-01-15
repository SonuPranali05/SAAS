pageextension 50008 "User Setup Pg Ext" extends "User Setup"
{
    layout
    {
        addafter(PhoneNo)
        {
            field("Allow Staging Modification"; Rec."Allow Staging Modification")
            {
                Caption = 'Allow Staging Modification';
                ApplicationArea = All;
            }
        }
    }
}
