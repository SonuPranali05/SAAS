page 99910 "ZATCA District Master"
{
    Caption = 'ZATCA District Master';
    PageType = Card;
    SourceTable = "ZATCA District Master";
    UsageCategory = Administration;
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';

                field(District; Rec.District)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the District field.';
                }
                field("District Arabic"; Rec."District Arabic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the District Arabic field.';
                }
            }
        }
    }
}
