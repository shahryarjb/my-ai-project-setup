# SPDX-FileCopyrightText: 2026 Mishka Group contributors <https://github.com/mishka-group/{{APP}}/graphs/contributors>
#
# SPDX-License-Identifier: Apache-2.0

defmodule Mix.Tasks.{{MODULE}}.Authorizers do
  @shortdoc "Fails on a resource, or an action of one, that no policy guards"

  @moduledoc """
  Reads the policies of every Ash resource of this application, listed in the domain or not, and fails
  when one is open or undecided:

      mix {{APP}}.authorizers

    * a resource whose rows are kept and that has no policy authorizer, or no policy;
    * an action no policy is about: Ash refuses it to everybody, so its policy was forgotten;
    * an action on rows (read, update, destroy) that no policy keeps to the actor's site, unless a
      bypass below lets it in;
    * a bypass for anything but AshOban's jobs, our own code's
      `{{MODULE}}.Resources.Checks.From{{NAME}}`, and the actions named in `@public`, which check their own caller.

  A form-only resource, which keeps nothing, is left out. `mix ci` runs it. It writes no file, so it is
  a plain task and no Igniter one, and it lives in `test/support` with the rest of what only checks this
  repository.
  """

  use Mix.Task

  alias Ash.Policy.Check
  alias Ash.Resource.Info
  alias {{MODULE}}.Resources.Checks.From{{NAME}}

  # FIT: the actions anybody may run, each of which checks its own caller.
  @public []

  @impl Mix.Task
  def run(_args) do
    Mix.Task.run("app.config")
    {:ok, modules} = :application.get_key(:{{APP}}, :modules)

    modules
    |> Enum.filter(&(Info.resource?(&1) and not test?(&1)))
    |> Enum.flat_map(&findings/1)
    |> report()
  end

  # The suite's own resources are open on purpose, to prove this check.
  defp test?(module), do: String.starts_with?(inspect(module), "{{MODULE}}.Test.")

  defp report([]), do: Mix.shell().info("Authorizers: every action is decided by a policy.")

  defp report(findings) do
    shell = Mix.shell()
    Enum.each(findings, &shell.error/1)
    Mix.raise("#{length(findings)} open or undecided action(s)")
  end

  @doc "What is open or undecided in `resource`, a sentence each."
  @spec findings(Ash.Resource.t()) :: [String.t()]
  def findings(resource) do
    policies = Ash.Policy.Info.policies(resource)

    cond do
      Info.data_layer(resource) == Ash.DataLayer.Simple ->
        []

      Ash.Policy.Authorizer not in Info.authorizers(resource) or policies == [] ->
        ["#{inspect(resource)} has no policy"]

      true ->
        {bypasses, rules} = Enum.split_with(policies, & &1.bypass?)
        opened(resource, bypasses) ++ undecided(resource, bypasses, rules)
    end
  end

  defp opened(resource, bypasses) do
    for bypass <- bypasses,
        not job?(bypass),
        not own_code?(bypass),
        not public?(bypass),
        do: "#{inspect(resource)} has a bypass for people"
  end

  defp own_code?(%{policies: checks}),
    do: Enum.all?(checks, &(&1.check_module == From{{NAME}}))

  defp public?(%{condition: condition}) do
    Enum.any?(List.wrap(condition), fn
      {Check.Action, opts} -> Enum.all?(List.wrap(opts[:action]), &(&1 in @public))
      _other -> false
    end)
  end

  defp job?(%{condition: condition}),
    do: Enum.any?(condition, &match?({AshOban.Checks.AshObanInteraction, _opts}, &1))

  defp undecided(resource, bypasses, rules) do
    fenced? = Info.multitenancy_attribute(resource) == :site_id

    Enum.flat_map(Info.actions(resource), fn action ->
      about = Enum.filter(rules, &about?(&1, action))
      let_in? = Enum.any?(bypasses, &(not job?(&1) and about?(&1, action)))

      cond do
        let_in? ->
          []

        about == [] ->
          ["#{inspect(resource)}.#{action.name} is decided by no policy"]

        fenced? and action.type in [:read, :update, :destroy] and not Enum.any?(about, &fence?/1) ->
          ["#{inspect(resource)}.#{action.name} is not kept to the actor's site"]

        true ->
          []
      end
    end)
  end

  defp about?(%{condition: condition}, action),
    do: condition |> List.wrap() |> Enum.all?(&holds?(&1, action))

  defp holds?({Check.Action, opts}, action), do: action.name in List.wrap(opts[:action])
  defp holds?({Check.ActionType, opts}, action), do: action.type in List.wrap(opts[:type])
  defp holds?({Check.Static, opts}, _action), do: opts[:result]
  defp holds?(_who_the_actor_is, _action), do: true

  defp fence?(%{policies: checks}) do
    Enum.any?(checks, fn check ->
      check.check_module == Check.Expression and inspect(check.check_opts) =~ "site_id"
    end)
  end
end
