# Copyright (C) 2026  Vikash Agarwal
#
# License: Ruby's or LGPL
#
# This library is free software: you can redistribute it and/or modify
# it under the terms of the GNU Lesser General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This library is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Lesser General Public License for more details.
#
# You should have received a copy of the GNU Lesser General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.

module Fixtures
  module Method_
    class HereDocument
      include GetText

      bindtextdomain("_", :path => Helper::Path.locale_path)

      def close_parenthesis_in_first_line
        _(<<-MESSAGE)
first line
second line
        MESSAGE
      end

      def close_parenthesis_after_content
        _(<<-MESSAGE
after content
        MESSAGE
        )
      end

      def squiggly
        _(<<~MESSAGE) % {:name => "name"}
          Hello %{name}
            indented
        MESSAGE
      end

      def same_line
        [_(<<-MESSAGE1), _("string"), _(<<-MESSAGE2)]
message1
        MESSAGE1
message2
        MESSAGE2
      end

      def embedded_expression
        _(<<-MESSAGE)
embedded #{expression}
        MESSAGE
      end

      def nested
        [expression(<<-OUTER), _(<<-MESSAGE)]
outer #{expression(<<-INNER)}
inner
        INNER
outer
        OUTER
after nested
        MESSAGE
      end
    end
  end
end
