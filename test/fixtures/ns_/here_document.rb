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
  module Methodns_
    class HereDocument
      include GetText

      bindtextdomain("ns_", :path => Helper::Path.locale_path)

      def here_document(count)
        ns_(<<-MESSAGE, <<-MESSAGES, count)
context|message
        MESSAGE
context|messages
        MESSAGES
      end
    end
  end
end
