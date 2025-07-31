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

  defp generate_primes(required, n, known_primes) do
    if prime?(n, known_primes) do
      generate_primes(required, n + 1, [n | known_primes])
    else
      generate_primes(required, n + 1, known_primes)
    end
  end

  defp prime?(@first_prime_number, _), do: true
  defp prime?(n, known_primes) do
    [] == (for d <- known_primes, rem(n, d) == 0, do: n)
  end
end