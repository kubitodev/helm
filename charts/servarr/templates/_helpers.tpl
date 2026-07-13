{{/*
Returns a non-empty string ("true") when the shared /media volume should be
mounted on the *arr containers. Returns empty otherwise.

Two mechanisms are honored, in order of precedence:
  1. sharedMedia.enabled + sharedMedia.existingClaim — the decoupled path,
     independent of jellyfin. Useful when jellyfin is disabled but the *arr
     apps still need a common media root.
  2. jellyfin.enabled + jellyfin.persistence.media.enabled — the legacy path,
     preserved for backwards compatibility with existing deployments.

Callers must still gate on their own <app>.persistence.enabled.

Usage:
  {{- if and .Values.sonarr.persistence.enabled (include "servarr.mediaEnabled" .) }}
*/}}
{{- define "servarr.mediaEnabled" -}}
{{- if or (and .Values.sharedMedia.enabled .Values.sharedMedia.existingClaim) (and .Values.jellyfin.enabled .Values.jellyfin.persistence.media.enabled) -}}
true
{{- end -}}
{{- end -}}

{{/*
Returns the PVC name to use for the shared /media volume.
Precedence:
  1. sharedMedia.existingClaim  (if sharedMedia.enabled)
  2. jellyfin.persistence.media.existingClaim  (legacy path)
  3. "<release>-jellyfin-media"  (default PVC created by this chart)
*/}}
{{- define "servarr.mediaClaimName" -}}
{{- if and .Values.sharedMedia.enabled .Values.sharedMedia.existingClaim -}}
{{ .Values.sharedMedia.existingClaim }}
{{- else if .Values.jellyfin.persistence.media.existingClaim -}}
{{ .Values.jellyfin.persistence.media.existingClaim }}
{{- else -}}
{{ .Release.Name }}-jellyfin-media
{{- end -}}
{{- end -}}
