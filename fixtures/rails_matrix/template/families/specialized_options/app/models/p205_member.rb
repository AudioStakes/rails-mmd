# frozen_string_literal: true

class P205Member < ApplicationRecord
  belongs_to :account_by_code,
             class_name: 'P205Account', foreign_key: :account_code, primary_key: :external_code,
             inverse_of: :members_by_code, optional: true
  belongs_to :account_by_tuple,
             class_name: 'P205Account', foreign_key: %i[account_tenant_code account_local_code],
             primary_key: %i[tenant_code local_code], inverse_of: :members_by_tuple, optional: true
end
