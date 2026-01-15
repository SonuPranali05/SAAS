pageextension 52003 "Test API Page" extends "Customer List"
{
    //ApplicationArea = All;
    Editable = true;
    ///Caption = 'UAT API Page';
    //PageType = Card;

    layout
    {

    }
    actions
    {
        addafter("Bank Accounts")

        {
            action(APIButton)
            {
                Caption = 'Api Button';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    APICU.RUNAPI();
                end;
            }
            action(XMLPORT)
            {
                Caption = 'salesInvXML';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    XMLP.Run();
                end;

            }
            action(CustXMLPORT)
            {
                Caption = 'Customer XMLPort';
                ApplicationArea = All;
                trigger OnAction()
                begin
                    XMLC.Run();
                end;

            }

        }
    }
    var
        APICU: Codeunit APICodeunit;
        XMLP: XmlPort 1600;
        XMLC: XmlPort 52000;
}