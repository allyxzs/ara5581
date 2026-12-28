# Command-line demo for ARA 5581 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5581"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5581.summary(lang)
puts Ara5581.privacy_note(lang)
puts
puts "== Ideas =="
Ara5581::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5581.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5581.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5581.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5581::Task.new("venue", true), Ara5581::Task.new("cake")]
guests = [Ara5581::Guest.new("Ana", 1, true), Ara5581::Guest.new("Bob", 1)]
moments = [Ara5581::Moment.new("19:00", "arrival"), Ara5581::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5581.tasks_done(tasks)}/#{tasks.size} (#{Ara5581.progress(Ara5581.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5581.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5581.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5581.budget_share(195.5, guests.size)}"
puts Ara5581.retrospective(moments, lang)
puts Ara5581.welcome("Allyson", lang)
