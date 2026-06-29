namespace ProductionListLine;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Manufacturing.ProductionBOM;

tableextension 55201 "PTR Table Ext 99000772 55201" extends "Production BOM Line"
{
    fields
    {
        field(55201; "PTR Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            ToolTip = 'Specifies the current unit cost of the item.';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Unit Cost" where("No." = field("No.")));
            Editable = false;
        }
        field(55202; "PTR Last Purchase Cost Posted"; Decimal)
        {
            Caption = 'Last Purchase Cost Posted';
            ToolTip = 'Specifies the last purchase cost posted for the item.';
            // FieldClass = FlowField;
            // CalcFormula = lookup(Item."PTR Last Purchase Cost Posted" where("No." = field("No.")));
            Editable = false;
        }
        field(55203; "PTR Item Header Description"; Text[100])
        {
            Caption = 'Item Header Description';
            ToolTip = 'Specifies a description for the header item.';
            Editable = false;
        }
    }
    procedure GetLastPurchaseCost(): Decimal
    var
        Item: Record Item;
        ValueEntry: Record "Value Entry";
        TotalCost: Decimal;
    begin
        if Type <> Type::Item then
            exit(0);
        if not Item.Get("No.") then
            exit(0);
        if Item.Type <> Item.Type::"Non-Inventory" then begin
            ValueEntry.SetRange("Item No.", Item."No.");
            if ValueEntry.IsEmpty() then
                exit(0);
            Item.CalcFields("PTR Last I/L Entry No.");
            ValueEntry.SetRange("Item Ledger Entry No.", Item."PTR Last I/L Entry No.");
            ValueEntry.SetRange("Expected Cost", false);
            if ValueEntry.FindSet() then begin
                repeat
                    TotalCost += ValueEntry."Cost per Unit";
                until ValueEntry.Next() = 0;
                Rec."PTR Last Purchase Cost Posted" := TotalCost;
                exit("PTR Last Purchase Cost Posted");
            end;
        end;
    end;

    procedure GetHeaderDescription(): Text[100]
    var
        ProductionBOMHeader: Record "Production BOM Header";
    begin
        if ProductionBOMHeader.Get("Production BOM No.") then
            exit(ProductionBOMHeader.Description);
        exit('');
    end;
}