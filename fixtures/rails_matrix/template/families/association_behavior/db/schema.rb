# frozen_string_literal: true

# rubocop:disable Metrics/BlockLength
ActiveRecord::Schema[7.2].define(version: 20_261_018_000_001) do
  create_table 'p207_accounts', force: :cascade do |t|
  end

  create_table 'p207_members', force: :cascade do |t|
    t.integer 'account_id', null: false
    t.integer 'custom_account_id'
  end

  create_table 'p207_profiles', force: :cascade do |t|
    t.integer 'account_id', null: false
  end

  create_table 'p207_notes', force: :cascade do |t|
    t.integer 'member_id', null: false
  end

  add_foreign_key 'p207_notes', 'p207_members', column: 'member_id'

  create_table 'p207_attachments', force: :cascade do |t|
    t.integer 'attachable_id', null: false
    t.string 'attachable_type', null: false
    t.integer 'attachments_count', default: 0
  end

  create_table 'p207_articles', force: :cascade do |t|
  end

  create_table 'p207_entries', force: :cascade do |t|
    t.integer 'entryable_id', null: false
    t.string 'entryable_type', null: false
    t.integer 'entries_count', default: 0
  end

  create_table 'p207_messages', force: :cascade do |t|
  end

  create_table 'p207_authors', force: :cascade do |t|
  end

  create_table 'p207_tags', force: :cascade do |t|
  end

  create_table 'p207_authors_tags', id: false, force: :cascade do |t|
    t.integer 'author_id', null: false
    t.integer 'tag_id', null: false
  end

  create_table 'p207_inverse_counter_accounts', force: :cascade do |t|
  end

  create_table 'p207_inverse_counter_members', force: :cascade do |t|
    t.integer 'account_id', null: false
  end

  add_index 'p207_inverse_counter_accounts', ['id'], name: 'index_p207_inverse_counter_accounts_on_id'
  add_index 'p207_inverse_counter_members', ['account_id'], name: 'index_p207_inverse_counter_members_on_account_id'

end
# rubocop:enable Metrics/BlockLength
