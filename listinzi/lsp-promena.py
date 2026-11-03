@server.feature(types.TEXT_DOCUMENT_DID_CHANGE)
def did_change(ls: BudgetLanguageServer, params: types.DidChangeTextDocumentParams):
    """pygls je već primenio izmene; proveravamo njegov aktuelni tekst."""
    publish_diagnostics(ls, params.text_document.uri)
