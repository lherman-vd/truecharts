{{- define "tc.v1.common.lib.volsync.moversecuritycontext" -}}
  {{- $creds := .creds -}}

  {{- $rootCtx := .rootCtx -}}
  {{- $objectData := .objectData -}}
  {{- $volsyncData := .volsyncData -}}
  {{- $target := get $volsyncData .target -}}

  {{- $sec := dict
      "runAsUser" $rootCtx.Values.securityContext.container.runAsUser
      "runAsGroup" $rootCtx.Values.securityContext.container.runAsGroup
      "fsGroup" $rootCtx.Values.securityContext.pod.fsGroup
  -}}

  {{- if $target.moverSecurityContext -}}
    {{- $items := list "runAsUser" "runAsGroup" "fsGroup" -}}
    {{- range $item := $items -}}
      {{- if hasKey $target.moverSecurityContext $item -}}
        {{- $_ := set $sec $item (get $target.moverSecurityContext $item) -}}
      {{- end -}}
    {{- end -}}
  {{- end }}

{{/* A null ID is left out, so the cluster sets it (eg OpenShift) */}}
moverSecurityContext:
  {{- range $item := (list "runAsUser" "runAsGroup" "fsGroup") }}
    {{- if not (kindIs "invalid" (get $sec $item)) }}
  {{ $item }}: {{ get $sec $item }}
    {{- end }}
  {{- end }}
{{- end -}}
