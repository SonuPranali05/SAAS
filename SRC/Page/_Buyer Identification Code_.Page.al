page 99902 "Buyer Identification Code"
{
    Caption = 'BuyerIdentificationCode List';
    PageType = List;
    SourceTable = "BuyerIdentificationCode";
    UsageCategory = Lists;
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Scheme ID"; Rec.SchemeID)
                {
                    ApplicationArea = all;
                }
                field("Scheme Description"; Rec.SchemeDescription)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
    actions
    {
    }
}
