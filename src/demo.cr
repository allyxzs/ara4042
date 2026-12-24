# Command-line demo for ARA 4042 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4042"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4042.summary(lang)
puts Ara4042.privacy_note(lang)
puts
puts "== Ideas =="
Ara4042::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4042.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4042.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4042.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4042::Task.new("venue", true), Ara4042::Task.new("cake")]
guests = [Ara4042::Guest.new("Ana", 1, true), Ara4042::Guest.new("Bob", 1)]
moments = [Ara4042::Moment.new("19:00", "arrival"), Ara4042::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4042.tasks_done(tasks)}/#{tasks.size} (#{Ara4042.progress(Ara4042.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4042.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4042.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4042.budget_share(195.5, guests.size)}"
puts Ara4042.retrospective(moments, lang)
puts Ara4042.welcome("Allyson", lang)
