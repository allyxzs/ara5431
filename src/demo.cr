# Command-line demo for ARA 5431 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5431"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5431.summary(lang)
puts Ara5431.privacy_note(lang)
puts
puts "== Ideas =="
Ara5431::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5431.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5431.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5431.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5431::Task.new("venue", true), Ara5431::Task.new("cake")]
guests = [Ara5431::Guest.new("Ana", 1, true), Ara5431::Guest.new("Bob", 1)]
moments = [Ara5431::Moment.new("19:00", "arrival"), Ara5431::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5431.tasks_done(tasks)}/#{tasks.size} (#{Ara5431.progress(Ara5431.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5431.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5431.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5431.budget_share(195.5, guests.size)}"
puts Ara5431.retrospective(moments, lang)
puts Ara5431.welcome("Allyson", lang)
