pageextension 50107 "Posted Purch. Receipt Ext" extends "Posted Purchase Receipt"
{
    layout
    {
        modify("Requested Receipt Date")
        {
            Caption = 'Request Date';
        }
        // Promised Receipt Date hanya dipakai di level line
        modify("Promised Receipt Date")
        {
            Visible = false;
        }
    }
}
