require "spec"
require "../src/ara5291"

describe Ara5291 do
  it "identifies itself in three languages" do
    Ara5291.summary("en").should contain("ARA 5291")
    Ara5291.summary("pt").should contain("ARA 5291")
    Ara5291.summary("es").should contain("ARA 5291")
  end

  it "has ideas in EN, PT and ES" do
    Ara5291::IDEAS.size.should eq(4)
    Ara5291::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5291.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5291::Task.new("a", true), Ara5291::Task.new("b")]
    Ara5291.tasks_done(tasks).should eq(1)
    guests = [Ara5291::Guest.new("Ana", 1, true), Ara5291::Guest.new("Bob", 2)]
    Ara5291.confirmed_count(guests).should eq(1)
    Ara5291.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5291.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5291::Moment.new("20:00", "toast"), Ara5291::Moment.new("19:00", "arrival")]
    Ara5291.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5291.search_ideas("", "en").size.should eq(4)
    Ara5291.privacy_note("en").should contain("device")
    Ara5291.privacy_note("pt").should contain("aparelho")
    Ara5291.privacy_note("es").should contain("dispositivo")
  end
end
