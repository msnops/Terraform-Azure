import azure.functions as func

app = func.FunctionApp(
    http_auth_level=func.AuthLevel.ANONYMOUS
)

@app.route(
    route="hello",
    methods=["GET", "POST"]
)
def hello(req: func.HttpRequest) -> func.HttpResponse:

    name = req.params.get("name")

    if not name:
        name = "World"

    return func.HttpResponse(
        f"Hello {name}! Your Azure Function is running.",
        status_code=200
    )