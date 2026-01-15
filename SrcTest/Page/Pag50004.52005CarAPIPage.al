//namespace SAAS.SAAS;

page 50004 "52005_Car_API_Page"
{
    PageType = API;
    APIVersion = 'v2.0';
    APIGroup = 'custom';
    APIPublisher = 'sd';

    ApplicationArea = All;
    // Caption = 'carAPIPage';
    DelayedInsert = true;
    EntityName = 'car';
    EntitySetName = 'cars';

    //ODataKeyFields = ID;
    SourceTable = "52001_ Car Table";

    layout
    {
        area(Content)
        {
            // repeater(General)
            // {


            field(id; Rec.ID)
            {
                Caption = 'ID';
            }
            field(modelNo; Rec."Model No")
            {
                Caption = 'Model No';
            }
            field(description; Rec.Description)
            {
                Caption = 'Description';
            }
            field(brand; Rec.Brand)
            {
                Caption = 'Brand';
            }

            field(engineType; Rec."Engine Type")
            {
                Caption = 'Engine Type';
            }
            field(power; Rec.Power)
            {
                Caption = 'Power';
            }
            //}
        }
    }
    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Insert(true);
        Rec.Modify(true);
        exit(false);
    end;

    trigger OnModifyRecord(): Boolean
    var
        Car: Record "52001_ Car Table";
    begin
        Car.Setrange(Id, Rec.ID);
        Car.FindFirst();
        if Rec."Model No" <> Car."Model No" then begin
            Car.TransferFields(Rec, false);
            Car.Rename(Rec."Model No");
            Rec.TransferFields(Car);
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.Delete(true);
    end;
}
