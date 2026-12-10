# frozen_string_literal: true

class P205Account < ApplicationRecord
  has_many :members_by_code,
           class_name: 'P205Member', foreign_key: :account_code, primary_key: :external_code,
           inverse_of: :account_by_code
  has_one :primary_member_by_code,
          class_name: 'P205Member', foreign_key: :account_code, primary_key: :external_code
  has_many :members_by_tuple,
           class_name: 'P205Member', foreign_key: %i[account_tenant_code account_local_code],
           primary_key: %i[tenant_code local_code], inverse_of: :account_by_tuple
  has_one :primary_member_by_tuple,
          class_name: 'P205Member', foreign_key: %i[account_tenant_code account_local_code],
          primary_key: %i[tenant_code local_code]
end
