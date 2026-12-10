# frozen_string_literal: true

class P207Author < ApplicationRecord
  has_and_belongs_to_many :tags,
                          class_name: 'P207Tag', dependent: :destroy,
                          touch: true, counter_cache: :authors_count
end
