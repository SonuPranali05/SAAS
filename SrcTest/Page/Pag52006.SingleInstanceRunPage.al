

page 52006 SingleInstanceRunPage
{
    ApplicationArea = All;
    Caption = 'SingleInstanceRunPage';
    PageType = Card;
    UsageCategory = Lists;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(SCU)
            {
                ApplicationArea = All;
                Caption = 'Single Instance Codeunit';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Image;


                trigger OnAction()
                var
                    SICU: Codeunit SingleInstanceCU;
                    SICU2: Codeunit SingleInstanceCU;
                begin
                    SICU.IncrementCounter();
                    SICU2.IncrementCounter();

                end;
            }
            action(NCU)
            {
                ApplicationArea = All;
                Caption = 'Normal Instance Codeunit';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Image;



                trigger OnAction()
                var
                    NICU: Codeunit "NormalInstance CU";
                    NICU2: Codeunit "NormalInstance CU";
                begin
                    NICU.IncrementCounter();
                    NICU2.IncrementCounter();
                end;
            }
            action(CAll)
            {
                ApplicationArea = All;
                Caption = 'Codeunit';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Image;



                trigger OnAction()
                var
                    CU: Codeunit SimpleCodeunitCall;
                begin
                    CU.Run();
                end;
            }
        }
    }


}
