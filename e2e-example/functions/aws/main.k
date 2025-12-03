
oxr = option("params").oxr # observed composite resource
_ocds = option("params").ocds # observed composed resources
_dxr = option("params").dxr # desired composite resource
dcds = option("params").dcds # desired composed resources
ctx = option("params")?.ctx
environment = ctx["apiextensions.crossplane.io/environment"]


_metadata = lambda name: str -> any {
    { annotations = { "krm.kcl.dev/composition-resource-name" = name }}
}

_items = [
    {
        apiVersion = "v1"
        kind = "ConfigMap"
        metadata = _metadata("example")
        metadata.name = "environment-example"
        data.environment = "{}".format(environment)
    }
]
items = _items
