package datadog

import data.kubernetes

name = input.metadata.name

deny[msg] {
	kubernetes.is_service
	some annotation
	config := input.metadata.annotations[annotation]
	regex.match(`ad\.datadoghq.com\/[\w-_]+\.instances`, annotation)
	not json.is_valid(config)
	msg = sprintf("[DOG-03] %s %s %s annotation must contain valid JSON", [input.kind, name, annotation])
}

deny[msg] {
	kubernetes.is_deployment
	some annotation
	config := input.spec.template.metadata.annotations[annotation]
	regex.match(`ad\.datadoghq.com\/[\w-_]+\.instances`, annotation)
	not json.is_valid(config)
	msg = sprintf("[DOG-03] %s %s %s template annotation must contain valid JSON", [input.kind, name, annotation])
}
