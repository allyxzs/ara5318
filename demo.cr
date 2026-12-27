# Command-line demo for ARA 5318 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5318"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5318.summary(lang)
puts Ara5318.privacy_note(lang)
puts
puts "== Ideas =="
Ara5318::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5318.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5318.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5318.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5318::Task.new("venue", true), Ara5318::Task.new("cake")]
guests = [Ara5318::Guest.new("Ana", 1, true), Ara5318::Guest.new("Bob", 1)]
moments = [Ara5318::Moment.new("19:00", "arrival"), Ara5318::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5318.tasks_done(tasks)}/#{tasks.size} (#{Ara5318.progress(Ara5318.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5318.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5318.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5318.budget_share(195.5, guests.size)}"
puts Ara5318.retrospective(moments, lang)
puts Ara5318.welcome("Allyson", lang)
