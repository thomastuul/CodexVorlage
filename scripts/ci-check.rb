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
  if template
    scanner = workflow.fetch("jobs").fetch("scanner")
    scan_steps = scanner.fetch("steps")
    abort "Scanner-Abnahme fehlt" unless mandatory?(scanner) && scanner["runs-on"] == "ubuntu-latest" &&
      !scanner.key?("permissions") && scan_steps.size == 2 && scan_steps.all? { |s| mandatory?(s) } &&
      scan_steps.first["uses"] == checkout.first["uses"] &&
      scan_steps.first["with"] == {"persist-credentials" => false} &&
      scan_steps.last["run"] == "bash scripts/ci-scanner.sh" &&
      !scan_steps.last.key?("shell") && !scanner.key?("defaults")
  end
  remaining = steps.drop(steps.index(checkout.first) + 1)
  diff = remaining.index do |step|
    mandatory?(step) && [nil, "bash"].include?(step["shell"]) &&
      !step.key?("working-directory") && step.dig("env", "PR_BASE") == '${{ github.event.pull_request.base.sha }}' &&
      step.dig("env", "PUSH_BEFORE") == '${{ github.event.before }}' &&
      step["run"].to_s.strip == "bash scripts/ci-diff.sh"
  end
  abort "Änderungsprüfung nach Checkout fehlt" unless diff
  remaining = remaining.drop(diff + 1)
  allowed = [expected, "./scripts/check.sh --structure-only", "./scripts/check.sh --secrets"]
  allowed << "./scripts/check.sh --minimal" if template
  steps.each do |step|
    step["run"].to_s.each_line do |line|
      command = line.sub(/\s+#.*/, "").strip
      next unless command.match?(%r{\A\./scripts/check\.sh(?:\s|$)})
      abort "Prüfmodus passt nicht zum Projektzustand" unless allowed.include?(command)
    end
  end
  valid = remaining.any? do |step|
    next false unless mandatory?(step) && step["run"].is_a?(String)
    next false unless [nil, "bash"].include?(step["shell"]) && !step.key?("working-directory")
    lines = step["run"].lines.map { |line| line.sub(/\s+#.*/, "").strip }.reject(&:empty?)
    lines.include?(expected) && (lines - allowed).empty?
  end
  abort "Pflichtschritt fehlt: #{expected}" unless valid
rescue StandardError => error
  abort "Workflow nicht lesbar (#{error.class})"
end
