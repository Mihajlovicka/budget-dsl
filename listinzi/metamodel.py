DEFAULT_GRAMMAR = Path(__file__).with_name("grammar.tx")


def load_metamodel():
    return metamodel_from_file(str(DEFAULT_GRAMMAR))
