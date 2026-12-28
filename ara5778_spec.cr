require "spec"
require "../src/ara5778"

describe Ara5778 do
  it "identifies itself in three languages" do
    Ara5778.summary("en").should contain("ARA 5778")
    Ara5778.summary("pt").should contain("ARA 5778")
    Ara5778.summary("es").should contain("ARA 5778")
  end

  it "has ideas in EN, PT and ES" do
    Ara5778::IDEAS.size.should eq(4)
    Ara5778::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5778.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5778::Task.new("a", true), Ara5778::Task.new("b")]
    Ara5778.tasks_done(tasks).should eq(1)
    guests = [Ara5778::Guest.new("Ana", 1, true), Ara5778::Guest.new("Bob", 2)]
    Ara5778.confirmed_count(guests).should eq(1)
    Ara5778.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5778.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5778::Moment.new("20:00", "toast"), Ara5778::Moment.new("19:00", "arrival")]
    Ara5778.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5778.search_ideas("", "en").size.should eq(4)
    Ara5778.privacy_note("en").should contain("device")
    Ara5778.privacy_note("pt").should contain("aparelho")
    Ara5778.privacy_note("es").should contain("dispositivo")
  end
end
