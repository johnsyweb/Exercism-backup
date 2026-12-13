defmodule Prime do
  @first_prime_number 2

  @doc """
  Generates the nth prime.
  """
  @spec nth(non_neg_integer) :: non_neg_integer
  def nth(0), do: raise("no zeroth prime")
  def nth(count) do
    count |> generate_primes(@first_prime_number, []) |> hd
  end


  defp generate_primes(required, _, known_primes)
  when length(known_primes) == required do
    known_primes
  end

  defp generate_primes(required, candidate, known_primes) do
    if prime?(candidate, known_primes) do
      generate_primes(required, candidate + 1, [candidate | known_primes])
    else
      generate_primes(required, candidate + 1, known_primes)
    end
  end

  defp prime?(@first_prime_number, _), do: true
  defp prime?(candidate, known_primes) do
    [] == (for d <- known_primes, rem(candidate, d) == 0, do: candidate)
  end
end