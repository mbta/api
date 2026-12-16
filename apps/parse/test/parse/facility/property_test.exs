defmodule Parse.Facility.PropertyTest do
  use ExUnit.Case, async: true
  import Parse.Facility.Property
  alias Model.Facility.Property

  describe "parse/1" do
    test "parses a CSV blob into a list of %Facility.Property{} structs" do
      blob = ~s(
"facility_id","property_id","value"
"park-001","enclosed","2")

      assert parse(blob) == [
               %Property{
                 name: "enclosed",
                 facility_id: "park-001",
                 value: 2
               }
             ]
    end

    test "doesn't decode non-numeric values" do
      blob = ~s(
"facility_id","property_id","value"
"park-001","operator","Republic Parking System")

      assert parse(blob) == [
               %Property{
                 name: "operator",
                 facility_id: "park-001",
                 value: "Republic Parking System"
               }
             ]
    end

    test "properly parses newlines in alternate service text" do
      blob =
        ~s(
"facility_id","property_id","value"
"park-001","alternate-service-text","Take the ramp to the parking lot.\\nTo board: Take the path near the accessible drop-off/pick-up area.")

      assert parse(blob) == [
               %Property{
                 name: "alternate-service-text",
                 facility_id: "park-001",
                 value:
                   "Take the ramp to the parking lot.\nTo board: Take the path near the accessible drop-off/pick-up area."
               }
             ]
    end
  end
end
