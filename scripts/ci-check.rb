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
  abort "Genau ein Checkout erforderlich" unless checkout.length == 1
  options = checkout.first.fetch("with", {})
  abort "Checkout muss den Ereignisstand im Projektstamm laden" if
    %w[ref repository path sparse-checkout].any? { |key| options.key?(key) }
  abort "Vollständige Historie erforderlich" unless options["fetch-depth"].to_s == "0"
  abort "Checkout ist optional" unless mandatory?(checkout.first)
  safe_checkout = !checkout.empty? && checkout.all? { |s|
      mandatory?(s) && s["uses"].match?(/\Aactions\/checkout@[a-f0-9]{40}\z/) &&
        s.dig("with", "persist-credentials") == false
    }
  unless safe_permissions && safe_checkout
    message = "Berechtigungen, Zeitlimit oder Checkout weichen vom Vorlagenprofil ab"
    abort message if template
    warn "WARNUNG: #{message}"
  end
  remaining = steps.drop(steps.index(checkout.first) + 1)
  diff = remaining.index do |step|
    mandatory?(step) && [nil, "bash"].include?(step["shell"]) &&
      !step.key?("working-directory") && step.dig("env", "BASE").to_s.include?("github.event.before") &&
      step["run"].to_s.strip.lines.last.to_s.strip == 'git diff --check "$BASE" HEAD'
  end
  abort "Änderungsprüfung nach Checkout fehlt" unless diff
  remaining = remaining.drop(diff + 1)
  valid = remaining.any? do |step|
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
