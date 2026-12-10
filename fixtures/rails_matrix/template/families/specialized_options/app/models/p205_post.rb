# frozen_string_literal: true

class P205Post < ApplicationRecord
  has_many :taggings,
           as: :taggable, class_name: 'P205Tagging', foreign_key: :taggable_ref,
           foreign_type: :taggable_kind,
           primary_key: :slug
end
