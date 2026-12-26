# Command-line demo for ARA 4388 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4388"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4388.summary(lang)
puts Ara4388.privacy_note(lang)
puts
puts "== Ideas =="
Ara4388::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4388.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4388.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4388.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4388::Task.new("venue", true), Ara4388::Task.new("cake")]
guests = [Ara4388::Guest.new("Ana", 1, true), Ara4388::Guest.new("Bob", 1)]
moments = [Ara4388::Moment.new("19:00", "arrival"), Ara4388::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4388.tasks_done(tasks)}/#{tasks.size} (#{Ara4388.progress(Ara4388.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4388.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4388.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4388.budget_share(195.5, guests.size)}"
puts Ara4388.retrospective(moments, lang)
puts Ara4388.welcome("Allyson", lang)
