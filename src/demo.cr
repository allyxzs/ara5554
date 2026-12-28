# Command-line demo for ARA 5554 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5554"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5554.summary(lang)
puts Ara5554.privacy_note(lang)
puts
puts "== Ideas =="
Ara5554::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5554.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5554.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5554.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5554::Task.new("venue", true), Ara5554::Task.new("cake")]
guests = [Ara5554::Guest.new("Ana", 1, true), Ara5554::Guest.new("Bob", 1)]
moments = [Ara5554::Moment.new("19:00", "arrival"), Ara5554::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5554.tasks_done(tasks)}/#{tasks.size} (#{Ara5554.progress(Ara5554.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5554.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5554.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5554.budget_share(195.5, guests.size)}"
puts Ara5554.retrospective(moments, lang)
puts Ara5554.welcome("Allyson", lang)
