require "yaml"

files = File.readlines("scripts/template-files.txt", chomp: true)
# Maintenance files are checked in the source tree only. The copy list
# deliberately excludes them so new projects start with blank templates.
maintenance = %w[.gitattributes docs/entwicklung/PROJEKTPLAN.md docs/entwicklung/UEBERGABE.md]
files.concat(maintenance) if maintenance.any? { |file| File.file?(file) }
if File.exist?(".git")
  tracked = IO.popen(["git", "ls-files", "-z"], &:read).split("\0")
  abort "Git-Dateiliste nicht lesbar" unless $?.success?
  missing = tracked - files
  abort "In Vorlagenliste ergänzen: #{missing.join(', ')}" unless missing.empty?
end
files.each do |file|
  if file == ".agents/skills"
    abort "Ungültiger Skill-Link: #{file}" unless File.symlink?(file) && File.readlink(file) == "../skills" && File.directory?(file)
    next
  end
  abort "Fehlt oder leer: #{file}" unless File.file?(file) && (file.end_with?(".gitkeep") || File.size?(file))
  next unless file.end_with?(".md")
  body = File.read(file)
  if file.end_with?("/SKILL.md")
    meta = YAML.safe_load(body.split(/^---\s*$/, 3).fetch(1))
    abort "Skill-Metadaten: #{file}" unless meta["name"] == File.basename(File.dirname(file)) &&
      !meta["description"].to_s.strip.empty?
  end
  body.scan(/\]\(([^)#]+)(?:#[^)]*)?\)/).flatten.each do |target|
    next if target.match?(/\A[a-z]+:/i)
    abort "Link in #{file}: #{target}" unless File.exist?(File.expand_path(target, File.dirname(file)))
  end
end
