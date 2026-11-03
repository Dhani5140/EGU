pageextension 50105 "Posted Purch. Invoice Ext" extends "Posted Purchase Invoice"
{
    layout
    {
        // Promised Receipt Date hanya di level line (lihat Posted Purch. Inv. Sub. Ext)
        addafter("Expected Receipt Date")
        {
            field("Request Date"; Rec."Request Date")
            {
                ApplicationArea = All;
            }
        }
    }
}
