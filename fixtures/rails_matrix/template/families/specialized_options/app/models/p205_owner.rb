# frozen_string_literal: true

class P205Owner < ApplicationRecord
  has_many :taggings, class_name: 'P205Tagging', foreign_key: :owner_id
  has_many :articles,
           through: :taggings, source: :taggable, source_type: 'P205Post'

  has_many :documents,
           as: :record, class_name: 'P205Asset', foreign_key: :record_ref,
           foreign_type: :record_kind, primary_key: :external_code
  has_one :primary_document,
          as: :record, class_name: 'P205Asset', foreign_key: :record_ref,
          foreign_type: :record_kind, primary_key: :external_code
end
