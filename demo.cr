# Command-line demo for ARA 5778 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5778"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5778.summary(lang)
puts Ara5778.privacy_note(lang)
puts
puts "== Ideas =="
Ara5778::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5778.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5778.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5778.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5778::Task.new("venue", true), Ara5778::Task.new("cake")]
guests = [Ara5778::Guest.new("Ana", 1, true), Ara5778::Guest.new("Bob", 1)]
moments = [Ara5778::Moment.new("19:00", "arrival"), Ara5778::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5778.tasks_done(tasks)}/#{tasks.size} (#{Ara5778.progress(Ara5778.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5778.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5778.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5778.budget_share(195.5, guests.size)}"
puts Ara5778.retrospective(moments, lang)
puts Ara5778.welcome("Allyson", lang)
