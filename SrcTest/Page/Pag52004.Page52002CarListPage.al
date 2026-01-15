namespace SAAS.SAAS;

page 52004 Page_52002_Car_ListPage
{
    ApplicationArea = All;
    Caption = 'Car Detail ';
    PageType = List;
    SourceTable = "52001_ Car Table";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the value of the Brand field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Engine Type"; Rec."Engine Type")
                {
                    ToolTip = 'Specifies the value of the Engine Type field.', Comment = '%';
                }
                field(ID; Rec.ID)
                {
                    ToolTip = 'Specifies the value of the ID field.', Comment = '%';
                }
                field("Model No"; Rec."Model No")
                {
                    ToolTip = 'Specifies the value of the Model No field.', Comment = '%';
                }
                field(Power; Rec.Power)
                {
                    ToolTip = 'Specifies the value of the Power field.', Comment = '%';
                }
            }
        }
    }
}
