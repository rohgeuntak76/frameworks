{{- define "appsmith.bundledMongoCredentials" -}}
{{- if and .Values.generateBundledDatabaseCredentials .Values.mongodb.enabled .Values.mongodb.auth.enabled }}
{{- if eq (include "mongodb.secretName" .Subcharts.mongodb) "appsmith-database-credentials" }}true{{- end }}
{{- end }}
{{- end -}}

{{- define "appsmith.bundledRedisCredentials" -}}
{{- if and .Values.generateBundledDatabaseCredentials .Values.redis.enabled .Values.redis.auth.enabled }}
{{- if eq (include "redis.secretName" .Subcharts.redis) "appsmith-database-credentials" }}true{{- end }}
{{- end }}
{{- end -}}

{{- define "appsmith.mongodb.hostname" -}}
{{- $name := include "mongodb.fullname" .Subcharts.mongodb -}}
{{- if eq .Values.mongodb.architecture "replicaset" -}}
{{- $name = include "mongodb.service.nameOverride" .Subcharts.mongodb -}}
{{- end -}}
{{- printf "%s.%s.svc.cluster.local" $name (include "mongodb.namespace" .Subcharts.mongodb) -}}
{{- end -}}

{{- define "appsmith.redis.hostname" -}}
{{- printf "%s-master.%s.svc.cluster.local" (include "common.names.fullname" .Subcharts.redis) .Release.Namespace -}}
{{- end -}}
