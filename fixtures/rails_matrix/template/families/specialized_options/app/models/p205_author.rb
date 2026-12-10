# frozen_string_literal: true

class P205Author < ApplicationRecord
  has_many :authorships, class_name: 'P205Authorship', foreign_key: :writer_id
end
