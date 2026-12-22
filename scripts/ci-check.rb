# Nur das dokumentierte Workflow-Profil prüfen. Kein Ausführen von Shelltext.
require "yaml"

def mandatory?(node)
  node.is_a?(Hash) && !(node.key?("if") || node.fetch("continue-on-error", false) != false)
end

begin
  workflow = YAML.safe_load(File.read(".github/workflows/ci.yml"))
  events = workflow["on"] || workflow[true] # YAML 1.1 liest on als true
  abort "push und pull_request fehlen" unless %w[push pull_request].all? { |e| events.include?(e) }
  unless events.is_a?(Array) || (events.is_a?(Hash) && %w[push pull_request].all? { |e| [nil, {}].include?(events[e]) })
    abort "Ungefilterte Ereignisse erforderlich"
  end
  job = workflow.fetch("jobs").fetch("verify")
  abort "verify muss verpflichtend sein" unless mandatory?(job)
  [workflow, job].each do |node|
    abort "Keine abweichenden run-Standards" if node.dig("defaults", "run")
  end
  steps = job.fetch("steps")
  abort "Runner fehlt" unless job["runs-on"]
  template = ARGV.first == "--template"
  expected = template ? "./scripts/check.sh --template" : "./scripts/check.sh"
  safe_permissions = workflow["permissions"] == {"contents"=>"read"} &&
      !job.key?("permissions") && job["timeout-minutes"] == 10
  checkout = steps.select { |s| s["uses"].to_s.start_with?("actions/checkout@") }
  safe_checkout = !checkout.empty? && checkout.all? { |s|
      mandatory?(s) && s["uses"].match?(/\Aactions\/checkout@[a-f0-9]{40}\z/) &&
        s.dig("with", "persist-credentials") == false
    }
  unless safe_permissions && safe_checkout
    message = "Berechtigungen, Zeitlimit oder Checkout weichen vom Vorlagenprofil ab"
    abort message if template
    warn "WARNUNG: #{message}"
  end
  valid = steps.any? do |step|
    next false unless mandatory?(step) && step["run"].is_a?(String)
    next false unless [nil, "bash"].include?(step["shell"]) && !step.key?("working-directory")
    lines = step["run"].lines.map { |line| line.sub(/\s+#.*/, "").strip }.reject(&:empty?)
    lines.include?(expected) && lines.all? { |line|
      line.match?(/\A\.\/scripts\/check\.sh(?: --(?:template|minimal|structure-only))?\z/)
    }
  end
  abort "Pflichtschritt fehlt: #{expected}" unless valid
rescue StandardError => error
  abort "Workflow nicht lesbar (#{error.class})"
end
