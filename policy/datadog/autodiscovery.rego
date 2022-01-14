package datadog

import data.kubernetes

name = input.metadata.name

deny[msg] {
	kubernetes.is_service
	annotation := "ad.datadoghq.com/service.instances"
	config := input.metadata.annotations[annotation]
	not json.is_valid(config)
	msg = sprintf("[DOG-03] %s %s %s annotation must contain valid JSON", [input.kind, name, annotation])
}
