codeunit 137113 "SCM Reservation Subscriber"
{
    EventSubscriberInstance = Manual;

    var
        ForceErrorForDocumentNo: Code[20];
        ForcedValidationErr: Label 'Forced error to simulate a validation failure during test.';
        ExpirationDateAndQtyLookupCount: Integer;

    procedure SetForceErrorForDocumentNo(DocumentNo: Code[20])
    begin
        ForceErrorForDocumentNo := DocumentNo;
    end;

    procedure ResetExpirationDateAndQtyLookupCount()
    begin
        ExpirationDateAndQtyLookupCount := 0;
    end;

    procedure GetExpirationDateAndQtyLookupCount(): Integer
    begin
        exit(ExpirationDateAndQtyLookupCount);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Order Subform", 'OnBeforeNoOnAfterValidate', '', false, false)]
    local procedure ForceErrorOnNoOnAfterValidate(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if (ForceErrorForDocumentNo <> '') and (SalesLine."Document No." = ForceErrorForDocumentNo) then
            Error(ForcedValidationErr);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracking Management", 'OnBeforeExistingExpirationDateAndQty', '', false, false)]
    local procedure CountOnBeforeExistingExpirationDateAndQty()
    begin
        ExpirationDateAndQtyLookupCount += 1;
    end;
}
