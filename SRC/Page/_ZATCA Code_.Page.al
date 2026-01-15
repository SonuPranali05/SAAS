page 99912 "ZATCA Code"
{
    ApplicationArea = All;
    Caption = 'ZATCA Code';
    PageType = List;
    SourceTable = "ZATCA CODE";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(Number; Rec.Number)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Number field.';
                }
            }
        }
    }
}
