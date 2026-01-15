pageextension 50028 "Country/RegionPageExt" extends "Countries/Regions"
{
    layout
    {
        addafter(Name)
        {
            field("Name Arabic"; Rec."Name Arabic")
            {
                ApplicationArea = All;
                Caption = 'Arabic Name';
            }
        }
    }
}
