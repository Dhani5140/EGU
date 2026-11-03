pageextension 50103 "Purch. Order Subform Ext" extends "Purchase Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify("Requested Receipt Date")
        {
            Caption = 'Request Date';
            Visible = true;
        }
        modify("Promised Receipt Date")
        {
            Visible = true;
        }
    }
}
