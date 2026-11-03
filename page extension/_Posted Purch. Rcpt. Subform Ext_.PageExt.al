pageextension 50104 "Posted Purch. Rcpt. Sub. Ext" extends "Posted Purchase Rcpt. Subform"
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
