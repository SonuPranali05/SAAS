tableextension 50010 "Customer Extension" extends Customer
{
    fields
    {
        field(50000; "Agent Code"; code[20])
        {
        }
        field(50001; "Walk-In Customer"; Boolean)
        {
        }
        //GITL_PG_12122024++
        field(50002; "Customer Type"; Option)
        {
            OptionMembers = " ", "B2B", "B2C";
            OptionCaption = ', B2B,B2C';

            trigger OnValidate()
            begin
            // If "Flag (B2B)" then begin
            //     TestField(Rec.);
            // end;
            end;
        }
    }
}
