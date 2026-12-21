function server_parameter(name, location, schema; kwargs...)
    entries = Any["name" => name, "in" => location, "schema" => schema]
    for (key, value) in kwargs
        push!(entries, replace(String(key), "_" => "") => value)
    end
    return OpenAPI.obj(entries...)
end

const SERVER_ROUNDTRIP_DOCUMENT = OpenAPI.obj(
    "openapi" => "3.1.0",
    "info" => OpenAPI.obj("title" => "Server Round Trip", "version" => "1.0.0"),
    "paths" => OpenAPI.obj(
        "/styles/{simple}/{label}/{matrix}/{mexp}" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "styles",
                "parameters" => Any[
                    server_parameter(
                        "simple",
                        "path",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string"));
                        required = true,
                    ),
                    server_parameter(
                        "label",
                        "path",
                        OpenAPI.obj("type" => "string");
                        required = true,
                        style = "label",
                    ),
                    server_parameter(
                        "matrix",
                        "path",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer"));
                        required = true,
                        style = "matrix",
                    ),
                    server_parameter(
                        "mexp",
                        "path",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer"));
                        required = true,
                        style = "matrix",
                        explode = true,
                    ),
                    server_parameter(
                        "qform",
                        "query",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string"));
                        required = true,
                        explode = false,
                    ),
                    server_parameter(
                        "qexp",
                        "query",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    ),
                    server_parameter(
                        "spaces",
                        "query",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string"));
                        style = "spaceDelimited",
                        explode = false,
                    ),
                    server_parameter(
                        "pipes",
                        "query",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string"));
                        style = "pipeDelimited",
                        explode = false,
                    ),
                    server_parameter(
                        "deep",
                        "query",
                        OpenAPI.obj(
                            "type" => "object",
                            "properties" => OpenAPI.obj(
                                "a" => OpenAPI.obj("type" => "string"),
                                "b" => OpenAPI.obj("type" => "integer"),
                            ),
                        );
                        style = "deepObject",
                        explode = true,
                    ),
                    server_parameter(
                        "obj",
                        "query",
                        OpenAPI.obj(
                            "type" => "object",
                            "properties" => OpenAPI.obj(
                                "x" => OpenAPI.obj("type" => "string"),
                                "y" => OpenAPI.obj("type" => "integer"),
                            ),
                        );
                        explode = true,
                    ),
                    server_parameter(
                        "X-Items",
                        "header",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer")),
                    ),
                    server_parameter("sess", "cookie", OpenAPI.obj("type" => "string")),
                    server_parameter(
                        "csv",
                        "cookie",
                        OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string"));
                        explode = false,
                    ),
                ],
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "echo",
                        "content" => OpenAPI.obj(
                            "application/json" => OpenAPI.obj(
                                "schema" => OpenAPI.obj("\$ref" => "#/components/schemas/StylesEcho"),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/form" => OpenAPI.obj(
            "post" => OpenAPI.obj(
                "operationId" => "submitForm",
                "requestBody" => OpenAPI.obj(
                    "required" => true,
                    "content" => OpenAPI.obj(
                        "application/x-www-form-urlencoded" => OpenAPI.obj(
                            "schema" => OpenAPI.obj(
                                "type" => "object",
                                "required" => Any["q", "meta"],
                                "properties" => OpenAPI.obj(
                                    "q" => OpenAPI.obj("type" => "string"),
                                    "limit" => OpenAPI.obj("type" => "integer"),
                                    "tags" => OpenAPI.obj(
                                        "type" => "array",
                                        "items" => OpenAPI.obj("type" => "string"),
                                    ),
                                    "meta" => OpenAPI.obj(
                                        "type" => "object",
                                        "required" => Any["code"],
                                        "properties" => OpenAPI.obj(
                                            "code" => OpenAPI.obj("type" => "string"),
                                        ),
                                        "additionalProperties" => false,
                                    ),
                                ),
                            ),
                        ),
                    ),
                ),
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "echo",
                        "content" => OpenAPI.obj(
                            "application/json" => OpenAPI.obj(
                                "schema" => OpenAPI.obj(
                                    "type" => "object",
                                    "properties" => OpenAPI.obj(
                                        "q" => OpenAPI.obj("type" => "string"),
                                        "limit" => OpenAPI.obj("type" => "integer"),
                                        "tags" => OpenAPI.obj(
                                            "type" => "array",
                                            "items" => OpenAPI.obj("type" => "string"),
                                        ),
                                        "meta" => OpenAPI.obj(
                                            "type" => "object",
                                            "required" => Any["code"],
                                            "properties" => OpenAPI.obj(
                                                "code" => OpenAPI.obj("type" => "string"),
                                            ),
                                            "additionalProperties" => false,
                                        ),
                                        "raw" => OpenAPI.obj("type" => "string"),
                                    ),
                                ),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/upload" => OpenAPI.obj(
            "post" => OpenAPI.obj(
                "operationId" => "upload",
                "requestBody" => OpenAPI.obj(
                    "required" => true,
                    "content" => OpenAPI.obj(
                        "multipart/form-data" => OpenAPI.obj(
                            "schema" => OpenAPI.obj(
                                "type" => "object",
                                "required" => Any["note", "file", "count"],
                                "properties" => OpenAPI.obj(
                                    "note" => OpenAPI.obj("type" => "string"),
                                    "file" => OpenAPI.obj(
                                        "type" => "string",
                                        "format" => "binary",
                                    ),
                                    "count" => OpenAPI.obj("type" => "integer"),
                                ),
                            ),
                        ),
                    ),
                ),
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "echo",
                        "content" => OpenAPI.obj(
                            "application/json" => OpenAPI.obj(
                                "schema" => OpenAPI.obj(
                                    "type" => "object",
                                    "properties" => OpenAPI.obj(
                                        "note" => OpenAPI.obj("type" => "string"),
                                        "bytes" => OpenAPI.obj("type" => "integer"),
                                        "count" => OpenAPI.obj("type" => "integer"),
                                    ),
                                ),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/text" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "textOut",
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "text",
                        "content" => OpenAPI.obj(
                            "text/plain" => OpenAPI.obj(
                                "schema" => OpenAPI.obj("type" => "string"),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/bin" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "binOut",
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "bytes",
                        "content" => OpenAPI.obj(
                            "application/octet-stream" => OpenAPI.obj(
                                "schema" => OpenAPI.obj("type" => "string"),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/custom" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "custom",
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "text",
                        "content" => OpenAPI.obj(
                            "text/plain" => OpenAPI.obj(
                                "schema" => OpenAPI.obj("type" => "string"),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "/nothing" => OpenAPI.obj(
            "put" => OpenAPI.obj(
                "operationId" => "noContent",
                "responses" => OpenAPI.obj(
                    "204" => OpenAPI.obj("description" => "empty"),
                ),
            ),
        ),
        "/empty-200" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "empty200",
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj("description" => "empty success"),
                ),
            ),
        ),
        "/null" => OpenAPI.obj(
            "get" => OpenAPI.obj(
                "operationId" => "nullOut",
                "responses" => OpenAPI.obj(
                    "200" => OpenAPI.obj(
                        "description" => "nullable success",
                        "content" => OpenAPI.obj(
                            "application/json" => OpenAPI.obj(
                                "schema" => OpenAPI.obj(
                                    "type" => Any["string", "null"],
                                ),
                            ),
                        ),
                    ),
                ),
            ),
        ),
    ),
    "components" => OpenAPI.obj(
        "schemas" => OpenAPI.obj(
            "StylesEcho" => OpenAPI.obj(
                "type" => "object",
                "properties" => OpenAPI.obj(
                    "simple" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    "label" => OpenAPI.obj("type" => "string"),
                    "matrix" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer")),
                    "mexp" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer")),
                    "qform" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    "qexp" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    "spaces" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    "pipes" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                    "deep" => OpenAPI.obj(
                        "type" => "object",
                        "properties" => OpenAPI.obj(
                            "a" => OpenAPI.obj("type" => "string"),
                            "b" => OpenAPI.obj("type" => "integer"),
                        ),
                    ),
                    "obj" => OpenAPI.obj(
                        "type" => "object",
                        "properties" => OpenAPI.obj(
                            "x" => OpenAPI.obj("type" => "string"),
                            "y" => OpenAPI.obj("type" => "integer"),
                        ),
                    ),
                    "items" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer")),
                    "sess" => OpenAPI.obj("type" => "string"),
                    "csv" => OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "string")),
                ),
            ),
        ),
    ),
)

const SERVER_IMPL_SOURCE = """
using HTTP

function styles(
    req,
    simple,
    label,
    matrix,
    mexp;
    qform,
    qexp = String[],
    spaces = String[],
    pipes = String[],
    deep = nothing,
    obj = nothing,
    x_items = Int[],
    sess = "",
    csv = String[],
)
    return (;
        simple,
        label,
        matrix,
        mexp,
        qform,
        qexp,
        spaces,
        pipes,
        deep = something(deep, (;)),
        obj = something(obj, (;)),
        items = x_items,
        sess,
        csv,
    )
end

submitform(req, body) = (;
    q = body.q,
    limit = body.limit isa Int ? body.limit : 0,
    tags = body.tags isa Vector ? body.tags : String[],
    meta = body.meta,
    raw = String(copy(req.body)),
)

upload(req, body) = (;
    note = body.note,
    bytes = length(body.file),
    count = body.count,
)

textout(req) = "plain text"

binout(req) = Vector{UInt8}(codeunits("raw-bytes"))

custom(req) = HTTP.Response(418, ["Content-Type" => "text/plain"], "teapot")

nocontent(req) = nothing

empty200(req) = nothing

nullout(req) = nothing
"""

@testset "server generation" begin
    server_source = OpenAPI.server(SERVER_ROUNDTRIP_DOCUMENT; name = "RoundTripServer")
    @test server_source == OpenAPI.server(SERVER_ROUNDTRIP_DOCUMENT; name = "RoundTripServer")
    @test startswith(server_source, "# Generated by OpenAPI.jl")
    @test occursin("register!", server_source)
    @test occursin(
        "styles(request, simple::Vector{String}, label::String, matrix::Vector{Int64}, mexp::Vector{Int64};",
        server_source,
    )

    server_host = Module(:ServerGenHost)
    Base.include_string(server_host, server_source, "RoundTripServer.jl")
    S = Base.invokelatest(getfield, server_host, :RoundTripServer)
    sregister(args...; kwargs...) =
        Base.invokelatest(getfield(S, :register!), args...; kwargs...)

    @testset "malformed parameter descriptors fail closed" begin
        entry = only(filter(
            item -> item.operation.id == "styles",
            Base.invokelatest(getfield, S, :_SERVER_OPS),
        ))
        descriptor = only(filter(
            item -> item.name == "label",
            entry.operation.parameters,
        ))
        function malformed_entry(changed)
            malformed = merge(descriptor, changed)
            operation = merge(
                entry.operation,
                (parameters = (malformed,), request = nothing),
            )
            return merge(
                entry,
                (
                    operation = operation,
                    path_args = (malformed.arg,),
                    required_body = false,
                ),
            )
        end
        function decode_arguments(malformed, raw)
            return Base.invokelatest(
                getfield(S, :_operation_arguments),
                malformed,
                Dict("label" => raw),
                "",
                Pair{String,String}[],
                UInt8[],
                nothing,
            )
        end

        validate_descriptor = getfield(S, :_validate_parameter_descriptor)
        content_descriptor = merge(
            descriptor,
            (
                style = :none,
                shape = :content,
                explode = nothing,
                content = ((
                    media_type = "application/json",
                    type = Any,
                    schema = nothing,
                    encodings = (),
                    fields = (),
                ),),
            ),
        )
        @test Base.invokelatest(validate_descriptor, content_descriptor) === nothing

        style_error = try
            decode_arguments(malformed_entry((style = :bogus,)), "abc")
            nothing
        catch error
            error
        end
        @test style_error isa ArgumentError
        @test occursin("unsupported path parameter style :bogus", style_error.msg)

        shape_error = try
            decode_arguments(malformed_entry((shape = :bogus,)), ".abc")
            nothing
        catch error
            error
        end
        @test shape_error isa ArgumentError
        @test occursin("unsupported parameter shape :bogus", shape_error.msg)

        explode_error = try
            decode_arguments(malformed_entry((explode = :bogus,)), ".abc")
            nothing
        catch error
            error
        end
        @test explode_error isa ArgumentError
        @test occursin("unsupported parameter explode value :bogus", explode_error.msg)

        object_descriptor = only(filter(
            item -> item.name == "deep",
            entry.operation.parameters,
        ))
        cookie_descriptor = merge(
            object_descriptor,
            (location = :cookie, style = :cookie),
        )
        cookie_operation = merge(
            entry.operation,
            (parameters = (cookie_descriptor,), request = nothing),
        )
        cookie_entry = merge(
            entry,
            (
                operation = cookie_operation,
                path_args = (),
                required_body = false,
            ),
        )
        _, cookie_kwargs = Base.invokelatest(
            getfield(S, :_operation_arguments),
            cookie_entry,
            Dict{String,String}(),
            "",
            ["Cookie" => "a=alpha; b=2"],
            UInt8[],
            nothing,
        )
        @test length(cookie_kwargs) == 1
        @test only(cookie_kwargs).first == cookie_descriptor.arg
        @test only(cookie_kwargs).second.a == "alpha"
        @test only(cookie_kwargs).second.b == 2
    end

    impl = Module(:ServerGenImpl)
    Base.include_string(impl, SERVER_IMPL_SOURCE, "ServerGenImpl.jl")

    @testset "missing implementations are reported" begin
        empty_impl = Module(:ServerGenEmptyImpl)
        router = HTTP.Router()
        error = try
            sregister(router, empty_impl)
            nothing
        catch caught
            caught
        end
        @test error isa ArgumentError
        @test occursin("missing handler functions", error.msg)
        @test occursin("styles(request", error.msg)
    end

    @test Base.invokelatest(getfield, S, :register) ===
          Base.invokelatest(getfield, S, :register!)

    middleware_hits = Ref(0)
    middleware = handler -> function (request)
        middleware_hits[] += 1
        return handler(request)
    end
    router = HTTP.Router()
    sregister(router, impl; middleware)
    prefixed = HTTP.Router()
    sregister(prefixed, impl; path_prefix = "/v3")

    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    prefixed_server = HTTP.serve!(prefixed, "127.0.0.1", 0; verbose = false)
    try
        port = HTTP.port(server)
        base = "http://127.0.0.1:$port"

        client_source = OpenAPI.client(SERVER_ROUNDTRIP_DOCUMENT; name = "RoundTripClient")
        client_host = Module(:ServerGenClientHost)
        Base.include_string(client_host, client_source, "RoundTripClient.jl")
        C = Base.invokelatest(getfield, client_host, :RoundTripClient)
        call(name, args...; kwargs...) =
            Base.invokelatest(getfield(C, name), args...; kwargs...)
        call(:server!, base)

        @testset "parameter style round trip" begin
            echo = call(
                :styles,
                ["a", "b/slash"],
                "labelled",
                [1, 2],
                [3, 4];
                qform = ["q1", "q,2"],
                qexp = ["e1", "e2"],
                spaces = ["s1", "s2"],
                pipes = ["p1", "p2"],
                deep = call(:StylesDeep, "deep", 7, Dict{String,Any}()),
                obj = call(:StylesObj, "ex", 9, Dict{String,Any}()),
                x_items = [10, 11],
                sess = "session-1",
                csv = ["c1", "c2"],
            )
            @test echo.simple == ["a", "b/slash"]
            @test echo.label == "labelled"
            @test echo.matrix == [1, 2]
            @test echo.mexp == [3, 4]
            @test echo.qform == ["q1", "q,2"]
            @test echo.qexp == ["e1", "e2"]
            @test echo.spaces == ["s1", "s2"]
            @test echo.pipes == ["p1", "p2"]
            @test echo.deep.a == "deep"
            @test echo.deep.b == 7
            @test echo.obj.x == "ex"
            @test echo.obj.y == 9
            @test echo.items == [10, 11]
            @test echo.sess == "session-1"
            @test echo.csv == ["c1", "c2"]
            @test middleware_hits[] == 1
        end

        @testset "form and multipart bodies round trip" begin
            meta = call(:SubmitformRequestMetaModel; code = "001")
            form_body = call(
                :SubmitformRequest;
                q = "001",
                limit = 5,
                tags = ["solo"],
                meta,
            )
            form_echo = call(:submitform, form_body)
            @test form_echo.q == "001"
            @test form_echo.limit == 5
            @test form_echo.tags == ["solo"]
            @test form_echo.meta.code == "001"
            @test !isempty(form_echo.raw)
            @test occursin("q=001", form_echo.raw)

            bytes = Vector{UInt8}(codeunits("valid UTF-8 binary"))
            upload_body = call(
                :UploadModelRequest;
                note = "note text",
                file = bytes,
                count = 7,
            )
            upload_echo = call(:upload, upload_body)
            @test upload_echo.note == "note text"
            @test upload_echo.bytes == length(bytes)
            @test upload_echo.count == 7
        end

        @testset "response encodings" begin
            @test call(:textout) == "plain text"
            @test call(:binout) == "raw-bytes"
            @test call(:nocontent) === nothing
            empty = call(:empty200; with_http_info = true)
            @test empty.status == 200
            @test empty.body === nothing
            nullable = call(:nullout; with_http_info = true)
            @test nullable.status == 200
            @test nullable.body === nothing
        end

        @testset "framework response passthrough" begin
            response = HTTP.get("$base/custom"; status_exception = false)
            @test response.status == 418
            @test String(response.body) == "teapot"
        end

        @testset "request error responses" begin
            RequestFailure = Base.invokelatest(getfield, S, :_RequestFailure)
            @test_throws RequestFailure Base.invokelatest(
                getfield(S, :_percent_decode),
                "%ZZ",
            )
            @test_throws RequestFailure Base.invokelatest(
                getfield(S, :_percent_decode),
                "%",
            )

            unicode = HTTP.get(
                "$base/styles/a/.l/;matrix=1/;mexp=1?qform=x&deep[%C3%A9]=value";
                status_exception = false,
            )
            @test unicode.status == 200
            unicode_echo = JSON.parse(unicode.body)
            @test unicode_echo["deep"]["é"] == "value"

            bad_path = HTTP.get(
                "$base/styles/a/.l/;matrix=oops/;mexp=1?qform=x";
                status_exception = false,
            )
            @test bad_path.status == 400
            @test occursin("matrix", String(bad_path.body))

            missing_required = HTTP.get(
                "$base/styles/a/.l/;matrix=1/;mexp=1";
                status_exception = false,
            )
            @test missing_required.status == 400
            @test occursin("qform", String(missing_required.body))

            invalid_body = HTTP.post(
                "$base/form";
                headers = ["Content-Type" => "application/json"],
                body = "{}",
                status_exception = false,
            )
            @test invalid_body.status == 415

            unknown_route = HTTP.get("$base/absent"; status_exception = false)
            @test unknown_route.status == 404
        end

        @testset "path prefix" begin
            prefixed_port = HTTP.port(prefixed_server)
            response = HTTP.get(
                "http://127.0.0.1:$prefixed_port/v3/text";
                status_exception = false,
            )
            @test response.status == 200
            @test String(response.body) == "plain text"
            unprefixed = HTTP.get(
                "http://127.0.0.1:$prefixed_port/text";
                status_exception = false,
            )
            @test unprefixed.status == 404
        end
    finally
        close(server)
        close(prefixed_server)
    end
end

@testset "server planning gates" begin
    @testset "framework selection" begin
        plan = OpenAPI.serverplan(SERVER_ROUNDTRIP_DOCUMENT; name = "GateServer")
        @test OpenAPI.server(plan; framework = "HTTP") isa String
        error = try
            OpenAPI.server(plan; framework = :Nope)
            nothing
        catch caught
            caught
        end
        @test error isa ArgumentError
        @test occursin("HTTP", error.msg)
    end

    @testset "multipart/mixed requests are rejected" begin
        document = OpenAPI.obj(
            "openapi" => "3.1.0",
            "info" => OpenAPI.obj("title" => "Mixed", "version" => "1.0.0"),
            "paths" => OpenAPI.obj(
                "/mixed" => OpenAPI.obj(
                    "post" => OpenAPI.obj(
                        "operationId" => "mixed",
                        "requestBody" => OpenAPI.obj(
                            "content" => OpenAPI.obj(
                                "multipart/mixed" => OpenAPI.obj(
                                    "schema" => OpenAPI.obj("type" => "object"),
                                ),
                            ),
                        ),
                        "responses" => OpenAPI.obj(
                            "204" => OpenAPI.obj("description" => "empty"),
                        ),
                    ),
                ),
            ),
        )
        error = try
            OpenAPI.serverplan(document)
            nothing
        catch caught
            caught
        end
        @test error isa OpenAPI.OpenAPIError
        @test any(
            diagnostic -> diagnostic.code === :unsupported_multipart_server_generation,
            error.diagnostics,
        )
        @test OpenAPI.plan(document) isa OpenAPI.ClientPlan
    end

    @testset "lossy request-body encodings are rejected" begin
        function body_encoding_document(schema, encoding)
            return OpenAPI.obj(
                "openapi" => "3.2.0",
                "info" => OpenAPI.obj("title" => "Encoding", "version" => "1.0.0"),
                "paths" => OpenAPI.obj(
                    "/encoded" => OpenAPI.obj(
                        "post" => OpenAPI.obj(
                            "operationId" => "encoded",
                            "requestBody" => OpenAPI.obj(
                                "content" => OpenAPI.obj(
                                    "multipart/form-data" => OpenAPI.obj(
                                        "schema" => schema,
                                        "encoding" => encoding,
                                    ),
                                ),
                            ),
                            "responses" => OpenAPI.obj(
                                "204" => OpenAPI.obj("description" => "empty"),
                            ),
                        ),
                    ),
                ),
            )
        end

        nested = body_encoding_document(
            OpenAPI.obj(
                "type" => "object",
                "properties" => OpenAPI.obj(
                    "bundle" => OpenAPI.obj(
                        "type" => "object",
                        "properties" => OpenAPI.obj(
                            "child" => OpenAPI.obj("type" => "string"),
                        ),
                    ),
                ),
            ),
            OpenAPI.obj(
                "bundle" => OpenAPI.obj(
                    "contentType" => "multipart/form-data",
                    "encoding" => OpenAPI.obj(
                        "child" => OpenAPI.obj("contentType" => "text/plain"),
                    ),
                ),
            ),
        )
        headers = body_encoding_document(
            OpenAPI.obj(
                "type" => "object",
                "properties" => OpenAPI.obj(
                    "file" => OpenAPI.obj("type" => "string", "format" => "binary"),
                ),
            ),
            OpenAPI.obj(
                "file" => OpenAPI.obj(
                    "headers" => OpenAPI.obj(
                        "X-Part" => OpenAPI.obj(
                            "schema" => OpenAPI.obj("type" => "string"),
                        ),
                    ),
                ),
            ),
        )
        styled = body_encoding_document(
            OpenAPI.obj(
                "type" => "object",
                "properties" => OpenAPI.obj(
                    "items" => OpenAPI.obj(
                        "type" => "array",
                        "items" => OpenAPI.obj("type" => "string"),
                    ),
                ),
            ),
            OpenAPI.obj(
                "items" => OpenAPI.obj("style" => "form", "explode" => false),
            ),
        )

        for (document, code) in (
            (nested, :unsupported_nested_server_encoding),
            (headers, :unsupported_multipart_server_headers),
            (styled, :unsupported_server_encoding_style),
        )
            error = @test_throws OpenAPI.OpenAPIError OpenAPI.serverplan(document)
            @test code in Set(diagnostic.code for diagnostic in error.value.diagnostics)
            @test OpenAPI.plan(document) isa OpenAPI.ClientPlan
        end
    end

    @testset "ambiguous exploded object parameters are rejected" begin
        exploded(name) = OpenAPI.obj(
            "name" => name,
            "in" => "query",
            "style" => "form",
            "explode" => true,
            "schema" => OpenAPI.obj(
                "type" => "object",
                "properties" => OpenAPI.obj("k" => OpenAPI.obj("type" => "string")),
            ),
        )
        document = OpenAPI.obj(
            "openapi" => "3.1.0",
            "info" => OpenAPI.obj("title" => "Ambiguous", "version" => "1.0.0"),
            "paths" => OpenAPI.obj(
                "/search" => OpenAPI.obj(
                    "get" => OpenAPI.obj(
                        "operationId" => "search",
                        "parameters" => Any[exploded("first"), exploded("second")],
                        "responses" => OpenAPI.obj(
                            "204" => OpenAPI.obj("description" => "empty"),
                        ),
                    ),
                ),
            ),
        )
        error = try
            OpenAPI.serverplan(document)
            nothing
        catch caught
            caught
        end
        @test error isa OpenAPI.OpenAPIError
        @test any(
            diagnostic -> diagnostic.code === :ambiguous_exploded_object_parameters,
            error.diagnostics,
        )
        @test OpenAPI.plan(document) isa OpenAPI.ClientPlan
    end
end

@testset "deepObject bracket paths" begin
    string_schema() = OpenAPI.obj("type" => "string")
    string_array() = OpenAPI.obj("type" => "array", "items" => string_schema())
    component(name) = OpenAPI.obj("\$ref" => "#/components/schemas/$name")
    deep(name, schema) = OpenAPI.obj(
        "name" => name,
        "in" => "query",
        "style" => "deepObject",
        "explode" => true,
        "schema" => schema,
    )
    document = OpenAPI.obj(
        "openapi" => "3.0.3",
        "info" => OpenAPI.obj("title" => "Listing", "version" => "1.0.0"),
        "paths" => OpenAPI.obj(
            "/items" => OpenAPI.obj(
                "get" => OpenAPI.obj(
                    "operationId" => "listItems",
                    "parameters" => Any[
                        deep(
                            "filters",
                            OpenAPI.obj("type" => "array", "items" => component("Filter")),
                        ),
                        deep("sorts", string_array()),
                        deep("page", component("Page")),
                        deep("labels", component("Labels")),
                    ],
                    "responses" => OpenAPI.obj(
                        "200" => OpenAPI.obj(
                            "description" => "echo",
                            "content" => OpenAPI.obj(
                                "application/json" => OpenAPI.obj("schema" => component("Echo")),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "components" => OpenAPI.obj(
            "schemas" => OpenAPI.obj(
                "Filter" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "field" => string_schema(),
                        "op" => string_schema(),
                        "values" => string_array(),
                        "limit" => OpenAPI.obj("type" => "integer"),
                    ),
                ),
                "Page" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "size" => OpenAPI.obj("type" => "integer"),
                        "tags" => string_array(),
                    ),
                ),
                "Labels" => OpenAPI.obj(
                    "type" => "object",
                    "additionalProperties" => string_schema(),
                ),
                "Echo" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "filters" => OpenAPI.obj("type" => "array", "items" => component("Filter")),
                        "sorts" => string_array(),
                        "page" => component("Page"),
                        "labels" => component("Labels"),
                    ),
                ),
            ),
        ),
    )
    # Array and nested deepObject schemas plan at strict (the default).
    @test OpenAPI.serverplan(document) isa OpenAPI.ServerPlan
    @test OpenAPI.plan(document) isa OpenAPI.ClientPlan

    server_host = Module(:DeepBracketServerHost)
    Base.include_string(
        server_host,
        OpenAPI.server(document; name = "DeepBracketServer"),
        "DeepBracketServer.jl",
    )
    S = Base.invokelatest(getfield, server_host, :DeepBracketServer)
    impl = Module(:DeepBracketImpl)
    Base.include_string(
        impl,
        """
        using OpenAPI
        present(value) = !(value === nothing || value === OpenAPI.Runtime.ABSENT)
        function listitems(request; filters = nothing, sorts = nothing, page = nothing, labels = nothing)
            echo = Dict{String,Any}()
            present(filters) && (echo["filters"] = filters)
            present(sorts) && (echo["sorts"] = sorts)
            present(page) && (echo["page"] = page)
            present(labels) && (echo["labels"] = labels)
            return echo
        end
        """,
        "DeepBracketImpl.jl",
    )
    router = HTTP.Router()
    Base.invokelatest(getfield(S, :register!), router, impl)
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        base = "http://127.0.0.1:$(HTTP.port(server))"
        fetch_items(query) = HTTP.get("$base/items?$query"; status_exception = false)
        parsed(response) = JSON.parse(String(response.body))

        client_host = Module(:DeepBracketClientHost)
        Base.include_string(
            client_host,
            OpenAPI.client(document; name = "DeepBracketClient"),
            "DeepBracketClient.jl",
        )
        C = Base.invokelatest(getfield, client_host, :DeepBracketClient)
        call(name, args...; kwargs...) =
            Base.invokelatest(getfield(C, name), args...; kwargs...)
        call(:server!, base)

        @testset "client encodes nested values as indexed bracket paths" begin
            filter = call(:FilterModel; field = "severity", values = ["error", "warning"])
            @test Base.invokelatest(
                OpenAPI.Runtime._query_parameter,
                "filters",
                [filter],
                :deepObject,
                true,
                false,
            ) == [
                ("filters[0][field]", "severity", false),
                ("filters[0][values][0]", "error", false),
                ("filters[0][values][1]", "warning", false),
            ]
        end

        @testset "typed client to server round trip" begin
            echo = call(
                :listitems;
                filters = [
                    call(
                        :FilterModel;
                        field = "severity",
                        op = "in",
                        values = ["error", "warning"],
                        limit = 5,
                    ),
                ],
                sorts = ["-created_at", "+name"],
                page = call(:Page; size = 20, tags = ["a", "b"]),
                labels = call(
                    :Labels;
                    additional_properties = Dict("env" => "prod", "0" => "zero"),
                ),
            )
            @test length(echo.filters) == 1
            @test echo.filters[1].field == "severity"
            @test echo.filters[1].op == "in"
            @test echo.filters[1].values == ["error", "warning"]
            @test echo.filters[1].limit == 5
            @test echo.sorts == ["-created_at", "+name"]
            @test echo.page.size == 20
            @test echo.page.tags == ["a", "b"]
            @test echo.labels.additional_properties == Dict("env" => "prod", "0" => "zero")
        end

        @testset "bracket-index wire format (qs default)" begin
            response = fetch_items(
                "filters[0][field]=severity&filters[0][op]=in&filters[0][values][0]=error" *
                "&filters[0][values][1]=warning&filters[0][limit]=5" *
                "&sorts[0]=-created_at&sorts[1]=%2Bname",
            )
            @test response.status == 200
            echo = parsed(response)
            @test echo["filters"] == [
                Dict(
                    "field" => "severity",
                    "op" => "in",
                    "values" => ["error", "warning"],
                    "limit" => 5,
                ),
            ]
            @test echo["sorts"] == ["-created_at", "+name"]
        end

        @testset "appended items, encoded brackets, sparse indices" begin
            response = fetch_items("sorts[]=a&sorts[]=b")
            @test response.status == 200
            @test parsed(response)["sorts"] == ["a", "b"]

            response = fetch_items("sorts%5B0%5D=2024&filters%5B0%5D%5Bfield%5D=f")
            @test response.status == 200
            echo = parsed(response)
            @test echo["sorts"] == ["2024"] # string schema keeps digits as text
            @test echo["filters"] == [Dict("field" => "f")]

            response = fetch_items("sorts[10]=late&sorts[2]=early")
            @test response.status == 200
            @test parsed(response)["sorts"] == ["early", "late"]
        end

        @testset "schema decides between array index and object key" begin
            response = fetch_items(
                "labels[0]=zero&labels[env]=prod&page[size]=20&page[tags][0]=a&page[tags][1]=b",
            )
            @test response.status == 200
            echo = parsed(response)
            @test echo["labels"] == Dict("0" => "zero", "env" => "prod")
            @test echo["page"] == Dict("size" => 20, "tags" => ["a", "b"])
        end

        @testset "shapes the schema rejects produce 400" begin
            response = fetch_items("sorts=plain")
            @test response.status == 400
            @test occursin("sorts", String(response.body))

            response = fetch_items("filters[0][values]=notarray")
            @test response.status == 400
            @test occursin("filters", String(response.body))

            @test fetch_items("filters[0][limit]=many").status == 400
            @test fetch_items("page[size]=abc").status == 400
        end
    finally
        close(server)
    end
end

@testset "deepObject discriminated unions" begin
    # Shaped like a listing API's filters: the variants declare no required
    # fields and allow extra properties, so every variant accepts any object
    # and only the discriminator tells them apart. A leaf must be typed by the
    # variant the discriminator names, not by the first variant that validates:
    # FilterSet does not declare `term`, so typing by it turned a search for
    # "42" into the number 42, which FilterSearch then rejected.
    string_schema() = OpenAPI.obj("type" => "string")
    component(name) = OpenAPI.obj("\$ref" => "#/components/schemas/$name")
    variants() = Any[component("FilterSet"), component("FilterRange"), component("FilterSearch")]
    filters(discriminator) = OpenAPI.obj(
        "type" => "array",
        "items" => OpenAPI.obj("discriminator" => discriminator, "anyOf" => variants()),
    )
    deep(name, schema) = OpenAPI.obj(
        "name" => name,
        "in" => "query",
        "style" => "deepObject",
        "explode" => true,
        "schema" => schema,
    )
    mapping = OpenAPI.obj(
        "FilterSet" => "#/components/schemas/FilterSet",
        "FilterRange" => "#/components/schemas/FilterRange",
        "FilterSearch" => "#/components/schemas/FilterSearch",
    )
    document = OpenAPI.obj(
        "openapi" => "3.0.3",
        "info" => OpenAPI.obj("title" => "Discriminated listing", "version" => "1.0.0"),
        "paths" => OpenAPI.obj(
            "/items" => OpenAPI.obj(
                "get" => OpenAPI.obj(
                    "operationId" => "listItems",
                    "parameters" => Any[
                        deep(
                            "filters",
                            filters(OpenAPI.obj("propertyName" => "type", "mapping" => mapping)),
                        ),
                        deep("implicit", filters(OpenAPI.obj("propertyName" => "type"))),
                    ],
                    "responses" => OpenAPI.obj(
                        "200" => OpenAPI.obj(
                            "description" => "echo",
                            "content" => OpenAPI.obj(
                                "application/json" => OpenAPI.obj("schema" => component("Echo")),
                            ),
                        ),
                    ),
                ),
            ),
        ),
        "components" => OpenAPI.obj(
            "schemas" => OpenAPI.obj(
                "FilterSet" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "type" => string_schema(),
                        "name" => string_schema(),
                        "data" => OpenAPI.obj("type" => "array", "items" => string_schema()),
                    ),
                ),
                "FilterRange" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "type" => string_schema(),
                        "name" => string_schema(),
                        "min" => OpenAPI.obj("type" => "number"),
                        "max" => OpenAPI.obj("type" => "number"),
                    ),
                ),
                "FilterSearch" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "type" => string_schema(),
                        "name" => string_schema(),
                        "term" => string_schema(),
                        "case_sensitive" => OpenAPI.obj("type" => "boolean"),
                    ),
                ),
                "Echo" => OpenAPI.obj(
                    "type" => "object",
                    "properties" => OpenAPI.obj(
                        "filters" => filters(OpenAPI.obj("propertyName" => "type", "mapping" => mapping)),
                        "implicit" => filters(OpenAPI.obj("propertyName" => "type")),
                    ),
                ),
            ),
        ),
    )
    @test OpenAPI.serverplan(document) isa OpenAPI.ServerPlan

    server_host = Module(:DeepUnionServerHost)
    Base.include_string(
        server_host,
        OpenAPI.server(document; name = "DeepUnionServer"),
        "DeepUnionServer.jl",
    )
    S = Base.invokelatest(getfield, server_host, :DeepUnionServer)
    impl = Module(:DeepUnionImpl)
    Base.include_string(
        impl,
        """
        using OpenAPI
        present(value) = !(value === nothing || value === OpenAPI.Runtime.ABSENT)
        function listitems(request; filters = nothing, implicit = nothing)
            echo = Dict{String,Any}()
            present(filters) && (echo["filters"] = filters)
            present(implicit) && (echo["implicit"] = implicit)
            return echo
        end
        """,
        "DeepUnionImpl.jl",
    )
    router = HTTP.Router()
    Base.invokelatest(getfield(S, :register!), router, impl)
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        base = "http://127.0.0.1:$(HTTP.port(server))"
        fetch_items(query) = HTTP.get("$base/items?$query"; status_exception = false)
        parsed(response) = JSON.parse(String(response.body))
        search(param, term) =
            "$param[0][type]=FilterSearch&$param[0][name]=global&$param[0][term]=$term"

        @testset "a search term keeps the string type its variant declares ($param)" for param in
            ("filters", "implicit")
            for term in ("42", "-5", "3.14", "1e3", "true", "null", "1797565148530", "abc123")
                response = fetch_items(search(param, term))
                @test response.status == 200
                response.status == 200 || continue
                @test parsed(response)[param] ==
                      [Dict("type" => "FilterSearch", "name" => "global", "term" => term)]
            end
        end

        @testset "each item is typed by its own variant ($param)" for param in
            ("filters", "implicit")
            response = fetch_items(
                search(param, "2024") * "&$param[0][case_sensitive]=true" *
                "&$param[1][type]=FilterSet&$param[1][name]=year&$param[1][data][0]=2024" *
                "&$param[2][type]=FilterRange&$param[2][name]=size&$param[2][min]=1" *
                "&$param[2][max]=2.5",
            )
            @test response.status == 200
            response.status == 200 || continue
            @test parsed(response)[param] == [
                Dict(
                    "type" => "FilterSearch",
                    "name" => "global",
                    "term" => "2024",
                    "case_sensitive" => true,
                ),
                Dict("type" => "FilterSet", "name" => "year", "data" => ["2024"]),
                Dict("type" => "FilterRange", "name" => "size", "min" => 1, "max" => 2.5),
            ]
        end

        @testset "the chosen variant still validates its leaves" begin
            @test fetch_items(
                "filters[0][type]=FilterRange&filters[0][name]=size&filters[0][min]=small",
            ).status == 400
            @test fetch_items(search("filters", "x") * "&filters[0][case_sensitive]=maybe").status ==
                  400
        end

        @testset "an unknown tag is a client error" begin
            response = fetch_items("filters[0][type]=FilterOther&filters[0][term]=42")
            @test response.status == 400
        end
    finally
        close(server)
    end
end


@testset "deepObject discriminator on a base schema" begin
    # The base schema owns the discriminator and its variants extend it through
    # `allOf`, so a variant leads back to the base, whose discriminator names
    # the same variant. Following it again recursed until the depth limit,
    # where every leaf became a JSON atom: the string `id` "7" became 7.
    string_schema() = OpenAPI.obj("type" => "string")
    component(name) = OpenAPI.obj("\$ref" => "#/components/schemas/$name")
    mapping = OpenAPI.obj(
        "cat" => "#/components/schemas/Cat",
        "dog" => "#/components/schemas/Dog",
    )
    deep(name, schema) = OpenAPI.obj(
        "name" => name,
        "in" => "query",
        "style" => "deepObject",
        "explode" => true,
        "schema" => schema,
    )
    extend(properties...) = OpenAPI.obj(
        "allOf" => Any[
            component("Pet"),
            OpenAPI.obj("type" => "object", "properties" => OpenAPI.obj(properties...)),
        ],
    )
    document = OpenAPI.obj(
        "openapi" => "3.0.3",
        "info" => OpenAPI.obj("title" => "Pets", "version" => "1.0.0"),
        "paths" => OpenAPI.obj(
            "/pets" => OpenAPI.obj(
                "get" => OpenAPI.obj(
                    "operationId" => "findPets",
                    "parameters" => Any[
                        deep("pet", component("Pet")),
                        deep(
                            "either",
                            OpenAPI.obj(
                                "type" => "object",
                                "discriminator" => OpenAPI.obj(
                                    "propertyName" => "kind",
                                    "mapping" => mapping,
                                ),
                                "anyOf" => Any[component("Cat"), component("Dog")],
                            ),
                        ),
                    ],
                    "responses" => OpenAPI.obj(
                        "204" => OpenAPI.obj("description" => "matched"),
                    ),
                ),
            ),
        ),
        "components" => OpenAPI.obj(
            "schemas" => OpenAPI.obj(
                "Pet" => OpenAPI.obj(
                    "type" => "object",
                    "required" => Any["kind"],
                    "properties" => OpenAPI.obj(
                        "kind" => string_schema(),
                        "id" => string_schema(),
                    ),
                    "discriminator" => OpenAPI.obj(
                        "propertyName" => "kind",
                        "mapping" => mapping,
                    ),
                ),
                "Cat" => extend("lives" => OpenAPI.obj("type" => "integer")),
                "Dog" => extend("good" => OpenAPI.obj("type" => "boolean")),
            ),
        ),
    )
    @test OpenAPI.serverplan(document) isa OpenAPI.ServerPlan

    server_host = Module(:DeepBaseServerHost)
    Base.include_string(
        server_host,
        OpenAPI.server(document; name = "DeepBaseServer"),
        "DeepBaseServer.jl",
    )
    S = Base.invokelatest(getfield, server_host, :DeepBaseServer)
    impl = Module(:DeepBaseImpl)
    Base.include_string(
        impl,
        """
        seen = Ref{Any}(nothing)
        findpets(request; pet = nothing, either = nothing) =
            (seen[] = something(pet, either); nothing)
        """,
        "DeepBaseImpl.jl",
    )
    router = HTTP.Router()
    Base.invokelatest(getfield(S, :register!), router, impl)
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        base = "http://127.0.0.1:$(HTTP.port(server))"
        fetch_pets(query) = HTTP.get("$base/pets?$query"; status_exception = false)
        seen() = Base.invokelatest(getfield, impl, :seen)[]

        for param in ("pet", "either")
            response = fetch_pets("$param[kind]=cat&$param[id]=7&$param[lives]=9")
            @test response.status == 204
            response.status == 204 || continue
            @test occursin("\"id\":\"7\"", JSON.json(seen()))
            response = fetch_pets("$param[kind]=dog&$param[id]=8&$param[good]=true")
            @test response.status == 204
            response.status == 204 || continue
            @test occursin("\"id\":\"8\"", JSON.json(seen()))
        end
        @test fetch_pets("either[kind]=cat&either[id]=7&either[lives]=many").status == 400
    finally
        close(server)
    end
end

@testset "deepObject leaves typed by every schema of a value" begin
    # A value can be described by several schemas at once: `allOf` members, a
    # chosen variant, and the schema's own `properties`. A leaf must be typed by
    # the schema that declares it, so an earlier member that does not declare
    # it must leave it alone: typing by `Pet` first turned Cat's `nick=42`
    # into the number 42, which Cat then rejected.
    S(type) = OpenAPI.obj("type" => type)
    object(properties...; extra...) =
        OpenAPI.obj("type" => "object", "properties" => OpenAPI.obj(properties...), extra...)
    component(name) = OpenAPI.obj("\$ref" => "#/components/schemas/$name")
    deep(name, schema) = OpenAPI.obj(
        "name" => name,
        "in" => "query",
        "style" => "deepObject",
        "explode" => true,
        "schema" => schema,
    )
    pets = OpenAPI.obj(
        "cat" => "#/components/schemas/Cat",
        "dog" => "#/components/schemas/Dog",
    )
    parameters = Any[
        # The base schema owns the discriminator; variants extend it.
        deep("pet", component("Pet")),
        deep(
            "either",
            OpenAPI.obj(
                "type" => "object",
                "discriminator" => OpenAPI.obj("propertyName" => "kind", "mapping" => pets),
                "anyOf" => Any[component("Cat"), component("Dog")],
            ),
        ),
        # The tag comes from an `allOf` member, the leaf from the variant.
        deep(
            "mixed",
            OpenAPI.obj(
                "type" => "object",
                "allOf" => Any[object("kind" => S("string"))],
                "discriminator" => OpenAPI.obj("propertyName" => "kind"),
                "oneOf" => Any[component("Count"), component("Label")],
            ),
        ),
        # The schema's own properties apply after its `allOf` members, and a
        # leaf no schema declares still becomes a JSON atom.
        deep(
            "own",
            object(
                "label" => S("string");
                allOf = Any[object("size" => S("number"))],
                additionalProperties = true,
            ),
        ),
        # Members describe different parts of a nested object and an array.
        deep(
            "nested",
            OpenAPI.obj(
                "type" => "object",
                "allOf" => Any[
                    object(
                        "owner" => object("age" => S("integer")),
                        "tags" => S("array"),
                    ),
                    object(
                        "owner" => object("name" => S("string")),
                        "tags" => OpenAPI.obj("type" => "array", "items" => S("string")),
                    ),
                ],
            ),
        ),
        # A union that nests itself: each level must be coerced once, not once
        # to validate and again to keep, or the work doubles per level.
        deep("chain", component("Node")),
    ]
    extend(properties...) =
        OpenAPI.obj("allOf" => Any[component("Pet"), object(properties...)])
    document = OpenAPI.obj(
        "openapi" => "3.0.3",
        "info" => OpenAPI.obj("title" => "Composed values", "version" => "1.0.0"),
        "paths" => OpenAPI.obj(
            "/things" => OpenAPI.obj(
                "get" => OpenAPI.obj(
                    "operationId" => "findThings",
                    "parameters" => parameters,
                    "responses" => OpenAPI.obj(
                        "204" => OpenAPI.obj("description" => "matched"),
                    ),
                ),
            ),
        ),
        "components" => OpenAPI.obj(
            "schemas" => OpenAPI.obj(
                "Pet" => object(
                    "kind" => S("string"),
                    "id" => S("string");
                    required = Any["kind"],
                    discriminator = OpenAPI.obj("propertyName" => "kind", "mapping" => pets),
                ),
                "Cat" => extend("lives" => S("integer"), "nick" => S("string")),
                "Dog" => extend("good" => S("boolean"), "nick" => S("string")),
                "Count" => object("kind" => S("string"), "value" => S("number")),
                "Label" => object("kind" => S("string"), "value" => S("string")),
                "Node" => OpenAPI.obj(
                    "type" => "object",
                    "oneOf" => Any[object("next" => component("Node"), "v" => S("string"))],
                ),
            ),
        ),
    )
    @test OpenAPI.serverplan(document) isa OpenAPI.ServerPlan

    server_host = Module(:DeepComposedServerHost)
    Base.include_string(
        server_host,
        OpenAPI.server(document; name = "DeepComposedServer"),
        "DeepComposedServer.jl",
    )
    S_ = Base.invokelatest(getfield, server_host, :DeepComposedServer)
    impl = Module(:DeepComposedImpl)
    Base.include_string(
        impl,
        """
        seen = Ref{Any}(nothing)
        function findthings(request; kwargs...)
            for (_, value) in kwargs
                value === nothing || (seen[] = value)
            end
            return nothing
        end
        """,
        "DeepComposedImpl.jl",
    )
    router = HTTP.Router()
    Base.invokelatest(getfield(S_, :register!), router, impl)
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        base = "http://127.0.0.1:$(HTTP.port(server))"
        fetch_things(query) = HTTP.get("$base/things?$query"; status_exception = false)
        # The model the handler received, or the status of a rejected request.
        function received(query)
            response = fetch_things(query)
            response.status == 204 || return response.status
            return Base.invokelatest(getfield, impl, :seen)[]
        end
        # A field of a received model by its document name: union wrappers are
        # unwrapped and undeclared keys are read from `additional_properties`.
        unwrap(model) = fieldnames(typeof(model)) == (:value,) ? model.value : model
        function field(model, names...)
            for name in names
                model = unwrap(model)
                symbol = Symbol(name)
                model = hasfield(typeof(model), symbol) ? getfield(model, symbol) :
                        model.additional_properties[name]
            end
            return model
        end

        for param in ("pet", "either")
            cat = received("$param[kind]=cat&$param[id]=7&$param[nick]=42&$param[lives]=9")
            @test field(cat, "id") == "7"
            @test field(cat, "nick") == "42"
            @test field(cat, "lives") === 9
            dog = received("$param[kind]=dog&$param[nick]=true&$param[good]=true")
            @test field(dog, "nick") == "true"
            @test field(dog, "good") === true
        end
        @test received("either[kind]=cat&either[lives]=many") == 400

        @test field(received("mixed[kind]=Label&mixed[value]=42"), "value") == "42"
        @test field(received("mixed[kind]=Count&mixed[value]=42"), "value") == 42

        own = received("own[size]=2.5&own[label]=42&own[extra]=5")
        @test field(own, "size") == 2.5
        @test field(own, "label") == "42"
        @test field(own, "extra") === 5

        nested = received(
            "nested[owner][age]=3&nested[owner][name]=42&nested[tags][0]=1&nested[tags][1]=true",
        )
        @test field(nested, "owner", "age") === 3
        @test field(nested, "owner", "name") == "42"
        @test field(nested, "tags") == ["1", "true"]

        chain(levels) = received("chain" * "[next]"^levels * "[v]=1")
        @test field(chain(2), "next", "next", "v") == "1"
        elapsed = @elapsed deep_chain = chain(20)
        @test field(deep_chain, fill("next", 20)..., "v") == "1"
        @test elapsed < 2
    finally
        close(server)
    end
end

@testset "explicit server reply statuses" begin
    @test OpenAPI.Reply === OpenAPI.Runtime.Reply
    payload = [1, 2]
    @test OpenAPI.Reply(Int16(202), payload).body === payload
    @test OpenAPI.Reply(big(599), nothing).status === 599
    @test OpenAPI.Reply{Any}(200, payload).body === payload
    for status in (true, -1, 0, 100, 199, 600, big(typemax(Int)) + 1)
        @test_throws ArgumentError OpenAPI.Reply(status, payload)
        @test_throws ArgumentError OpenAPI.Reply{Vector{Int}}(status, payload)
    end
    @test_throws MethodError OpenAPI.Reply(200.0, payload)

    ref(name) = OpenAPI.obj("\$ref" => "#/components/schemas/$name")
    response(schema; media = "application/json") = OpenAPI.obj(
        "description" => "reply",
        "content" => OpenAPI.obj(media => OpenAPI.obj("schema" => schema)),
    )
    record(field, type) = OpenAPI.obj(
        "type" => "object", "required" => [field],
        "properties" => OpenAPI.obj(field => OpenAPI.obj("type" => type)),
        "additionalProperties" => false,
    )
    route(id, responses) = OpenAPI.obj("get" => OpenAPI.obj(
        "operationId" => id, "responses" => responses,
    ))
    document = OpenAPI.obj(
        "openapi" => "3.1.0",
        "info" => OpenAPI.obj("title" => "Explicit replies", "version" => "1.0.0"),
        "paths" => OpenAPI.obj(
            "/choose" => route("choose", OpenAPI.obj(
                "default" => response(ref("Fallback")),
                "4XX" => response(ref("RangeError")),
                "404" => response(ref("MissingItem")),
                "200" => response(ref("Widget")),
                "201" => response(ref("Widget")),
                "202" => response(ref("Accepted")),
            )),
            "/documented" => route("documented", OpenAPI.obj("200" => response(ref("Widget")))),
            "/only-errors" => route("onlyErrors", OpenAPI.obj("404" => response(ref("MissingItem")))),
            "/empty" => route("emptyReply", OpenAPI.obj("204" => OpenAPI.obj("description" => "empty"))),
            "/nullable" => route("nullableReply", OpenAPI.obj(
                "202" => response(OpenAPI.obj("type" => ["string", "null"])),
            )),
            "/text" => route("textReply", OpenAPI.obj(
                "203" => response(OpenAPI.obj("type" => "string", "minLength" => 2); media = "text/plain"),
            )),
            "/binary" => route("binaryReply", OpenAPI.obj(
                "206" => response(OpenAPI.obj("type" => "string", "format" => "binary"); media = "application/octet-stream"),
            )),
            "/sequence" => route("sequenceReply", OpenAPI.obj(
                "202" => response(OpenAPI.obj("type" => "array", "items" => OpenAPI.obj("type" => "integer")); media = "application/x-ndjson"),
            )),
            "/named-reply" => route("namedReply", OpenAPI.obj("200" => response(ref("Reply")))),
        ),
        "components" => OpenAPI.obj("schemas" => OpenAPI.obj(
            "Widget" => record("value", "integer"),
            "Accepted" => record("ticket", "string"),
            "MissingItem" => record("missing", "string"),
            "RangeError" => record("problem", "string"),
            "Fallback" => record("fallback", "string"),
            "Reply" => record("value", "integer"),
        )),
    )
    source = OpenAPI.server(document; name = "ExplicitReplyServer")
    @test source == OpenAPI.server(document; name = "ExplicitReplyServer")
    @test occursin("#     choose(request)\n", source)
    @test !occursin("#     choose(request) ->", source)
    @test occursin("# OpenAPI.Reply(status, body)", source)
    host = Module(:ExplicitReplyHost)
    Base.include_string(host, source, "ExplicitReplyServer.jl")
    S = Base.invokelatest(getfield, host, :ExplicitReplyServer)
    sget(name) = Base.invokelatest(getfield, S, name)
    @test sget(:Reply) !== OpenAPI.Reply
    @test isconcretetype(sget(:Reply))
    @test all(entry -> !occursin(" -> ", entry.signature), sget(:_SERVER_OPS))
    model(name, value) = Base.invokelatest(sget(name), value)
    current = Ref{Any}(nothing)
    handler = req -> current[]
    impl = (; choose = handler, documented = handler, onlyerrors = handler,
        emptyreply = handler, nullablereply = handler, textreply = handler,
        binaryreply = handler, sequencereply = handler, namedreply = handler)
    router = HTTP.Router()
    Base.invokelatest(sget(:register!), router, impl)
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        base = "http://127.0.0.1:$(HTTP.port(server))"
        function request(path, value)
            current[] = value
            return HTTP.get(base * path; status_exception = false)
        end
        parsed(response) = JSON.parse(String(copy(response.body)))
        widget = model(:Widget, 7)
        accepted = model(:Accepted, "queued")
        for (status, body, expected) in (
            (200, widget, Dict("value" => 7)),
            (201, widget, Dict("value" => 7)),
            (202, accepted, Dict("ticket" => "queued")),
            (404, model(:MissingItem, "gone"), Dict("missing" => "gone")),
            (409, model(:RangeError, "conflict"), Dict("problem" => "conflict")),
            (599, model(:Fallback, "other"), Dict("fallback" => "other")),
        )
            result = request("/choose", OpenAPI.Reply(status, body))
            @test result.status == status
            @test parsed(result) == expected
            @test HTTP.header(result, "Content-Type") == "application/json"
        end

        plain = request("/choose", widget)
        @test plain.status == 200
        @test parsed(plain) == Dict("value" => 7)
        @test request("/choose", accepted).status == 500
        invalid = request("/choose", OpenAPI.Reply(202, widget))
        @test invalid.status == 500
        @test occursin("schema validation failed", String(invalid.body))
        @test request("/choose", OpenAPI.Reply(404, model(:RangeError, "wrong exact schema"))).status == 500
        @test request("/choose", OpenAPI.Reply(409, model(:Fallback, "wrong range schema"))).status == 500

        missing = request("/documented", OpenAPI.Reply(418, widget))
        @test missing.status == 500
        @test occursin("operation documented does not document response status 418", String(missing.body))
        @test request("/only-errors", nothing).status == 200
        @test request("/only-errors", OpenAPI.Reply(404, model(:MissingItem, "gone"))).status == 404

        empty = request("/empty", OpenAPI.Reply(204, nothing))
        @test empty.status == 204
        @test isempty(empty.body)
        @test request("/empty", OpenAPI.Reply(204, "unexpected")).status == 500
        nullable = request("/nullable", OpenAPI.Reply(202, nothing))
        @test nullable.status == 202
        @test String(nullable.body) == "null"
        @test request("/nullable", OpenAPI.Reply(202, 1)).status == 500
        text = request("/text", OpenAPI.Reply(203, "ok"))
        @test text.status == 203
        @test String(text.body) == "ok"
        @test HTTP.header(text, "Content-Type") == "text/plain"
        @test request("/text", OpenAPI.Reply(203, "x")).status == 500
        @test request("/text", OpenAPI.Reply(203, nothing)).status == 500
        binary = request("/binary", OpenAPI.Reply(206, UInt8[0x00, 0xff]))
        @test binary.status == 206
        @test binary.body == UInt8[0x00, 0xff]
        sequence = request("/sequence", OpenAPI.Reply(202, [1, 2]))
        @test sequence.status == 202
        @test String(sequence.body) == "1\n2\n"
        @test request("/sequence", OpenAPI.Reply(202, ["bad"])).status == 500
        named = request("/named-reply", OpenAPI.Reply(200, model(:Reply, 9)))
        @test named.status == 200
        @test parsed(named) == Dict("value" => 9)

        raw = request("/choose", HTTP.Response(418, ["X-Raw" => "yes"], "unvalidated"))
        @test raw.status == 418
        @test HTTP.header(raw, "X-Raw") == "yes"
        @test String(raw.body) == "unvalidated"

        client_source = OpenAPI.client(document; name = "ExplicitReplyClient")
        client_host = Module(:ExplicitReplyClientHost)
        Base.include_string(client_host, client_source, "ExplicitReplyClient.jl")
        C = Base.invokelatest(getfield, client_host, :ExplicitReplyClient)
        cget(name) = Base.invokelatest(getfield, C, name)
        client = Base.invokelatest(cget(:Client), base)
        @test cget(:Reply) !== OpenAPI.Reply
        for (status, body, name, field, expected) in (
            (200, widget, :Widget, :value, 7),
            (201, widget, :Widget, :value, 7),
            (202, accepted, :Accepted, :ticket, "queued"),
        )
            current[] = OpenAPI.Reply(status, body)
            result = Base.invokelatest(cget(:choose); client, with_http_info = true)
            @test result.status == status
            @test result.body isa cget(name)
            @test getfield(result.body, field) == expected
        end
        current[] = OpenAPI.Reply(404, model(:MissingItem, "gone"))
        failure = try
            Base.invokelatest(cget(:choose); client)
            nothing
        catch error
            error
        end
        @test failure isa cget(:ApiError)
        @test failure.status == 404
        @test failure.decode_error === nothing
        @test failure.decoded isa cget(:MissingItem)
        @test failure.decoded.missing == "gone"
    finally
        close(server)
    end
end

@testset "invokelatest middleware picks up redefined handlers" begin
    document = """
    openapi: 3.1.0
    info: {title: Revisable, version: 1.0.0}
    paths:
      /greet:
        get:
          operationId: greet
          responses:
            "200":
              description: greeting
              content:
                text/plain:
                  schema: {type: string}
    """
    host = Module(:RevisableServerHost)
    Base.include_string(host, OpenAPI.server(document; name = "RevisableServer"), "RevisableServer.jl")
    S = Base.invokelatest(getfield, host, :RevisableServer)
    impl = Module(:RevisableImpl)
    Core.eval(impl, :(greet(request) = "v1"))
    router = HTTP.Router()
    Base.invokelatest(Base.invokelatest(getfield, S, :register!), router, impl;
        middleware = handler -> (request -> Base.invokelatest(handler, request)))
    server = HTTP.serve!(router, "127.0.0.1", 0; verbose = false)
    try
        url = "http://127.0.0.1:$(HTTP.port(server))/greet"
        @test String(HTTP.get(url).body) == "v1"
        # Revise redefines methods in place; the running server must use the new one.
        Core.eval(impl, :(greet(request) = "v2"))
        @test String(HTTP.get(url).body) == "v2"
    finally
        close(server)
    end
end
