# Command-line demo for ARA 4149 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4149"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4149.summary(lang)
puts Ara4149.privacy_note(lang)
puts
puts "== Ideas =="
Ara4149::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4149.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4149.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4149.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4149::Task.new("venue", true), Ara4149::Task.new("cake")]
guests = [Ara4149::Guest.new("Ana", 1, true), Ara4149::Guest.new("Bob", 1)]
moments = [Ara4149::Moment.new("19:00", "arrival"), Ara4149::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4149.tasks_done(tasks)}/#{tasks.size} (#{Ara4149.progress(Ara4149.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4149.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4149.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4149.budget_share(195.5, guests.size)}"
puts Ara4149.retrospective(moments, lang)
puts Ara4149.welcome("Allyson", lang)
