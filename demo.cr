# Command-line demo for ARA 4476 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4476"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4476.summary(lang)
puts Ara4476.privacy_note(lang)
puts
puts "== Ideas =="
Ara4476::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4476.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4476.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4476.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4476::Task.new("venue", true), Ara4476::Task.new("cake")]
guests = [Ara4476::Guest.new("Ana", 1, true), Ara4476::Guest.new("Bob", 1)]
moments = [Ara4476::Moment.new("19:00", "arrival"), Ara4476::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4476.tasks_done(tasks)}/#{tasks.size} (#{Ara4476.progress(Ara4476.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4476.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4476.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4476.budget_share(195.5, guests.size)}"
puts Ara4476.retrospective(moments, lang)
puts Ara4476.welcome("Allyson", lang)
