namespace SAAS.SAAS;

page 52005 "CAR Integration Setup"
{
    ApplicationArea = All;
    Caption = 'CAR Integration Setup';
    PageType = Card;
    SourceTable = "CAR INTEGRATION SETUP";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(SETUP)
            {
                Caption = 'SETUP';

                field("Client ID"; Rec."Client ID")
                {
                    ToolTip = 'Specifies the value of the Client ID field.', Comment = '%';
                }
                field("Client Secret Key"; Rec."Client Secret Key")
                {
                    ToolTip = 'Specifies the value of the Client Secret Key field.', Comment = '%';
                }
                field("Grant Type"; Rec."Grant Type")
                {
                    ToolTip = 'Specifies the value of the Grant Type field.', Comment = '%';
                }
                field(Id; Rec.Id)
                {
                    ToolTip = 'Specifies the value of the Id field.', Comment = '%';
                }
                field(Scope; Rec.Scope)
                {
                    ToolTip = 'Specifies the value of the Scope field.', Comment = '%';
                }
                field("Token Generation URL"; Rec."Token Generation URL")
                {

                }
            }
        }
    }
}
