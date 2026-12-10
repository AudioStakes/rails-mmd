# frozen_string_literal: true

class P205Entry < ApplicationRecord
  delegated_type :record,
                 types: %w[P205Owner], foreign_key: :record_ref, foreign_type: :record_kind,
                 primary_key: :external_code
end
