def parse_file(dsl_path):
    try:
        return load_metamodel().model_from_file(str(dsl_path))
    except (TextXError, OSError) as error:
        raise ParseError(str(error)) from error
