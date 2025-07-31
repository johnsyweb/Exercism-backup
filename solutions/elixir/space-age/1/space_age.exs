defmodule SpaceAge do
  @seconds_per_year %{
    :mercury => 7600526,
    :venus => 19411026,
    :earth => 31557600,
    :mars => 59359776,
    :jupiter => 374222565,
    :saturn => 928792568,
    :uranus => 2652994591,
    :neptune => 5196280668,
  }

  @type planet :: :mercury | :venus | :earth | :mars | :jupiter
                | :saturn | :uranus | :neptune

  @doc """
  Return the number of years a person that has lived for 'seconds' seconds is
  aged on 'planet'.
  """
  @spec age_on(planet, pos_integer) :: float
  def age_on(planet, seconds) do
     seconds / Map.get(@seconds_per_year, planet)
  end
end