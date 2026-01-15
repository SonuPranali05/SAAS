
pageextension 52002 CurrenciresPageext extends Currencies
{

    actions
    {
        addafter("Exch. &Rates")
        {
            action(GetExchangeRate)
            {
                Caption = 'Get Exc Rate';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    GetExchangeRate: Codeunit 52002;
                begin
                    GetExchangeRate.GetExchangeRate(Rec);
                end;
            }
        }
    }
}
