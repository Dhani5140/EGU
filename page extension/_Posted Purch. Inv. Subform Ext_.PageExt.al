pageextension 50106 "Posted Purch. Inv. Sub. Ext" extends "Posted Purch. Invoice Subform"
{
    layout
    {
        addafter("No.")
        {
            field("Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
            }
        }
        // Field extension, diisi saat posting (MII Subscriber)
        addafter("Unit of Measure Code")
        {
            field("Request Date"; Rec."Request Date")
            {
                ApplicationArea = All;
            }
            field("Promised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
            }
        }
    }
}
