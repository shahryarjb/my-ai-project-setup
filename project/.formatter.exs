# SPDX-FileCopyrightText: 2026 Mishka Group contributors <https://github.com/mishka-group/{{APP}}/graphs/contributors>
#
# SPDX-License-Identifier: Apache-2.0

[
  import_deps: [
    :ash_paper_trail,
    :ash_postgres,
    :ash_json_api,
    :ash_phoenix,
    :ash_oban,
    :ash_rate_limiter,
    :ash,
    :reactor,
    :mishka_gervaz,
    :guarded_struct,
    :ecto,
    :ecto_sql,
    :phoenix
  ],
  subdirectories: ["priv/*/migrations"],
  plugins: [Spark.Formatter, Phoenix.LiveView.HTMLFormatter],
  inputs: ["{mix,.formatter}.exs", "{config,lib,test}/**/*.{heex,ex,exs}"]
]
