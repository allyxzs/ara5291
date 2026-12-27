# Command-line demo for ARA 5291 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5291"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5291.summary(lang)
puts Ara5291.privacy_note(lang)
puts
puts "== Ideas =="
Ara5291::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5291.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5291.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5291.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5291::Task.new("venue", true), Ara5291::Task.new("cake")]
guests = [Ara5291::Guest.new("Ana", 1, true), Ara5291::Guest.new("Bob", 1)]
moments = [Ara5291::Moment.new("19:00", "arrival"), Ara5291::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5291.tasks_done(tasks)}/#{tasks.size} (#{Ara5291.progress(Ara5291.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5291.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5291.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5291.budget_share(195.5, guests.size)}"
puts Ara5291.retrospective(moments, lang)
puts Ara5291.welcome("Allyson", lang)
