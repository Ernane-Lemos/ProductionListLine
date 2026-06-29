namespace ProductionListLine;

using Microsoft.Inventory.Item;
using Microsoft.Manufacturing.ProductionBOM;

page 55201 "PTR ProductionListLine"
{
    PageType = List;
    Caption = 'Production List Line';
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Production BOM Line";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = Manufacturing;
                }
                field("PTR Item Header Description"; HeaderDescription)
                {
                    ApplicationArea = Manufacturing;
                    Caption = 'Item Header Description';
                    ToolTip = 'Specifies the description from the header.';
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = Manufacturing;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = Manufacturing;

                    trigger OnValidate()
                    var
                        Item: Record "Item";
                    begin
                        if Rec."Variant Code" = '' then
                            VariantCodeMandatory := Item.IsVariantMandatory(Rec.Type = Rec.Type::Item, Rec."No.");
                    end;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = Planning;
                    Visible = false;
                    ShowMandatory = VariantCodeMandatory;

                    trigger OnValidate()
                    var
                        Item: Record "Item";
                    begin
                        if Rec."Variant Code" = '' then
                            VariantCodeMandatory := Item.IsVariantMandatory(Rec.Type = Rec.Type::Item, Rec."No.");
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Manufacturing;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Calculation Formula"; Rec."Calculation Formula")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field(Length; Rec.Length)
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field(Depth; Rec.Depth)
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Quantity per"; Rec."Quantity per")
                {
                    ApplicationArea = Manufacturing;
                }
                field("Unit Cost"; Rec."PTR Unit Cost")
                {
                    ApplicationArea = Manufacturing;
                }
                field("PTR Last Purchase Cost Posted"; LastPurchaseCostPosted)
                {
                    ApplicationArea = Manufacturing;
                    Caption = 'Last Purchase Cost Posted';
                    ToolTip = 'Specifies the total last purchase cost posted from item card.';
                }
                field("PTR Total Unit Cost"; TotalUnitCost)
                {
                    ApplicationArea = Manufacturing;
                    Caption = 'Total Unit Cost';
                    ToolTip = 'Specifies the total unit cost calculated from Quantity per multiplied by Unit Cost.';
                    Editable = false;
                    DecimalPlaces = 0 : 6;
                }

                field("PTR Total Last Purch. Cost"; TotalLastPurchCost)
                {
                    ApplicationArea = Manufacturing;
                    Caption = 'Total Last Purchase Cost Posted';
                    ToolTip = 'Specifies the total last purchase cost calculated from Quantity per multiplied by Last Purchase Cost Posted.';
                    Editable = false;
                    DecimalPlaces = 0 : 6;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = Manufacturing;
                }
                field("Scrap %"; Rec."Scrap %")
                {
                    ApplicationArea = Manufacturing;
                }
                field("Routing Link Code"; Rec."Routing Link Code")
                {
                    ApplicationArea = Manufacturing;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Position 2"; Rec."Position 2")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Position 3"; Rec."Position 3")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Lead-Time Offset"; Rec."Lead-Time Offset")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = Manufacturing;
                    Visible = false;
                }
            }
        }
    }
    actions
    {
        area(navigation)
        {
            action("Where-used")
            {
                ApplicationArea = Manufacturing;
                Caption = 'Where-used';
                Image = "Where-Used";

                trigger OnAction()
                var
                    ProdBOMWhereUsed: Page "Prod. BOM Where-Used";
                    ProductionBOMHeader: Record "Production BOM Header";
                begin
                    if ProductionBOMHeader.Get(Rec."Production BOM No.") then begin
                        ProdBOMWhereUsed.SetProdBOM(ProductionBOMHeader, WorkDate());
                        ProdBOMWhereUsed.RunModal();
                        Clear(ProdBOMWhereUsed);
                    end;
                end;
            }
        }
        area(Promoted)
        {
            actionref("Where-used_Promoted"; "Where-used") { }
        }
    }
    trigger OnAfterGetRecord()
    begin
        HeaderDescription := Rec.GetHeaderDescription();
        LastPurchaseCostPosted := Rec.GetLastPurchaseCost();
        TotalUnitCost := Rec."Quantity per" * Rec."PTR Unit Cost";
        TotalLastPurchCost := Rec."Quantity per" * LastPurchaseCostPosted;
    end;

    var
        VariantCodeMandatory: Boolean;
        LastPurchaseCostPosted: Decimal;
        TotalUnitCost: Decimal;
        TotalLastPurchCost: Decimal;
        HeaderDescription: Text[100];
}