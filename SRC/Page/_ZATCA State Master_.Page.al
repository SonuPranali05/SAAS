page 99911 "ZATCA State Master"
{
    Caption = 'ZATCA State Master';
    PageType = list;
    SourceTable = "ZATCA State Master";
    UsageCategory = Lists;
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';

                field(State; Rec.State)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the State field.';
                }
                field("State Arabic"; Rec."State Arabic")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the State Arabic field.';
                }
            }
        }
    }
}
