defmodule Parse.Facility.Property do
  @moduledoc """

  Parser for facility_properties.txt

  """
  use Parse.Simple

  alias Model.Facility.Property

  def parse_row(row) do
    %Property{
      name: copy(row["property_id"]),
      facility_id: copy(row["facility_id"]),
      value: decode_value(copy(row["value"]), row["property_id"])
    }
  end

  defp decode_value(value, "alternate-service-text") do
    String.replace(value, "\\n", "\n")
  end

  defp decode_value(value, _) do
    case Integer.parse(value) do
      {integer, ""} -> integer
      _ -> value
    end
  end
end
