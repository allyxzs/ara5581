require "spec"
require "../src/ara5581"

describe Ara5581 do
  it "identifies itself in three languages" do
    Ara5581.summary("en").should contain("ARA 5581")
    Ara5581.summary("pt").should contain("ARA 5581")
    Ara5581.summary("es").should contain("ARA 5581")
  end

  it "has ideas in EN, PT and ES" do
    Ara5581::IDEAS.size.should eq(4)
    Ara5581::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5581.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5581::Task.new("a", true), Ara5581::Task.new("b")]
    Ara5581.tasks_done(tasks).should eq(1)
    guests = [Ara5581::Guest.new("Ana", 1, true), Ara5581::Guest.new("Bob", 2)]
    Ara5581.confirmed_count(guests).should eq(1)
    Ara5581.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5581.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5581::Moment.new("20:00", "toast"), Ara5581::Moment.new("19:00", "arrival")]
    Ara5581.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5581.search_ideas("", "en").size.should eq(4)
    Ara5581.privacy_note("en").should contain("device")
    Ara5581.privacy_note("pt").should contain("aparelho")
    Ara5581.privacy_note("es").should contain("dispositivo")
  end
end
