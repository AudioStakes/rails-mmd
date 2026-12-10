# frozen_string_literal: true

class P205Tagging < ApplicationRecord
  belongs_to :owner, class_name: 'P205Owner'
  belongs_to :taggable,
             polymorphic: true, foreign_key: :taggable_ref, foreign_type: :taggable_kind,
             primary_key: :slug
end
