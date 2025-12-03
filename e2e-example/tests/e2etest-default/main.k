import models.io.upbound.dev.meta.v1alpha1 as metav1alpha1
import models.io.upbound.example.v1alpha1 as example


_items = [
    metav1alpha1.E2ETest{
        metadata.name: "default"
        spec = {
            crossplane.autoUpgrade.channel: "Rapid"
            defaultConditions: ["Ready"]
            manifests: [
                example.Example {
                    metadata= {
                        name = "environment"
                        namespace = "default"
                    }
                    spec = {}
                }
            ]
            initResources = [
                {
                    apiVersion = "apiextensions.crossplane.io/v1beta1"
                    kind = "EnvironmentConfig"
                    metadata = {
                        name = "test"
                        labels = {
                            "example.e2e.com/environment" = "true"
                        }
                    }
                    data = {
                        foo = "bar"
                        vpcId = "vpc-1234567890"
                    }
                }
            ]
            extraResources: []
            skipDelete: False
            timeoutSeconds: 4500
        }
    }
]
items= _items