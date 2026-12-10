# frozen_string_literal: true

class P205Asset < ApplicationRecord
  belongs_to :record,
             polymorphic: true, foreign_key: :record_ref, foreign_type: :record_kind,
             primary_key: :external_code
end
