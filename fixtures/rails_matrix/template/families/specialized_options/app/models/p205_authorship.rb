# frozen_string_literal: true

class P205Authorship < ApplicationRecord
  belongs_to :publication, class_name: 'P205Publication'
  belongs_to :writer, class_name: 'P205Author'
end
