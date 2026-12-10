# frozen_string_literal: true

class P207Account < ApplicationRecord
  has_many :members,
           class_name: 'P207Member', dependent: :destroy
  has_one :profile,
          class_name: 'P207Profile', dependent: :nullify, touch: :profile_touched_at
  has_many :notes, through: :members, source: :notes, dependent: :delete_all
  has_one :latest_note, through: :members, source: :notes, dependent: :destroy
end
