# frozen_string_literal: true

class P205Publication < ApplicationRecord
  has_many :authorships, class_name: 'P205Authorship', foreign_key: :publication_id
  has_many :contributors, through: :authorships, source: :writer
end
