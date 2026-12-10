# frozen_string_literal: true

require 'active_record'
require 'fileutils'
require 'json'

def tuple(value)
  Array(value).map(&:to_s)
end

def reflection(klass, name)
  klass.reflect_on_association(name)
end

P205Member.delete_all
P205Account.delete_all
P205Publication.delete_all
P205Author.delete_all
P205Authorship.delete_all
P205Owner.delete_all
P205Asset.delete_all
P205Tagging.delete_all
P205Post.delete_all
P205Entry.delete_all

account = P205Account.create!(external_code: 'ACC-1', tenant_code: 'TEN-1', local_code: 'LOC-1')
P205Member.create!(account_code: 'ACC-1', account_tenant_code: 'TEN-1', account_local_code: 'LOC-1')

owner = P205Owner.create!(external_code: 'OWN-1')
post = P205Post.create!(slug: 'post-1')
P205Tagging.create!(owner_id: owner.id, taggable_ref: post.slug, taggable_kind: 'P205Post')
P205Asset.create!(record_ref: owner.external_code, record_kind: 'P205Owner')
P205Entry.create!(record_ref: owner.external_code, record_kind: 'P205Owner')
publication = P205Publication.create!
author = P205Author.create!
P205Authorship.create!(publication: publication, writer: author)

account_by_code = reflection(P205Member, :account_by_code)
account_members_by_code = reflection(P205Account, :members_by_code)
account_primary_member_by_code = reflection(P205Account, :primary_member_by_code)
account_by_tuple = reflection(P205Member, :account_by_tuple)
account_members_by_tuple = reflection(P205Account, :members_by_tuple)
account_primary_member_by_tuple = reflection(P205Account, :primary_member_by_tuple)
explicit_source = reflection(P205Publication, :contributors)
typed_source = reflection(P205Owner, :articles)
polymorphic_root = reflection(P205Asset, :record)
polymorphic_inverse = reflection(P205Owner, :documents)
typed_polymorphic_inverse = reflection(P205Owner, :primary_document)
delegated_root = reflection(P205Entry, :record)

typed_target = typed_source.options[:source_type]&.safe_constantize

payload = {
  rails_version: ActiveRecord.version.to_s,
  direct_primary_key: {
    belongs_to: {
      foreign_key: tuple(account_by_code.foreign_key),
      referenced_key: tuple(account_by_code.association_primary_key(P205Account)),
      loaded: P205Member.first&.account_by_code == P205Account.first
    },
    has_many: {
      foreign_key: tuple(account_members_by_code.foreign_key),
      referenced_key: tuple(account_members_by_code.active_record_primary_key),
      loaded_ids: [P205Account.first&.id]
    },
    has_one: {
      foreign_key: tuple(account_primary_member_by_code.foreign_key),
      referenced_key: tuple(account_primary_member_by_code.active_record_primary_key),
      loaded_id: P205Account.first&.id
    },
    composite_belongs_to: {
      foreign_key: tuple(account_by_tuple.foreign_key),
      referenced_key: tuple(account_by_tuple.association_primary_key(P205Account)),
      loaded: P205Member.first&.account_by_tuple == P205Account.first
    },
    composite_has_many: {
      foreign_key: tuple(account_members_by_tuple.foreign_key),
      referenced_key: tuple(account_members_by_tuple.active_record_primary_key),
      loaded_ids: [P205Account.first&.id]
    },
    composite_has_one: {
      foreign_key: tuple(account_primary_member_by_tuple.foreign_key),
      referenced_key: tuple(account_primary_member_by_tuple.active_record_primary_key),
      loaded_id: P205Account.first&.id
    }
  },
  explicit_source: {
    source_name: explicit_source.source_reflection.name.to_s,
    target_class: explicit_source.klass.name,
    chain: explicit_source.collect_join_chain.map { |entry| entry.name.to_s }
  },
  source_type: {
    source_name: typed_source.source_reflection.name.to_s,
    source_polymorphic: typed_source.source_reflection.polymorphic?,
    source_type: typed_source.options[:source_type],
    target_class: typed_target&.name,
    foreign_key: tuple(typed_source.foreign_key),
    foreign_type: typed_source.foreign_type.to_s,
    referenced_key: tuple(typed_source.association_primary_key(typed_target || P205Post)),
    chain: typed_source.collect_join_chain.map { |entry| entry.name.to_s }
  },
  specialized_as: {
    interface: polymorphic_inverse.options[:as].to_s,
    root_foreign_key: tuple(polymorphic_root.foreign_key),
    root_foreign_type: polymorphic_root.foreign_type.to_s,
    root_referenced_key: tuple(polymorphic_root.association_primary_key(P205Owner)),
    inverse_foreign_key: tuple(polymorphic_inverse.foreign_key),
    inverse_foreign_type: polymorphic_inverse.type.to_s,
    inverse_referenced_key: tuple(polymorphic_inverse.active_record_primary_key),
    has_one_foreign_key: tuple(typed_polymorphic_inverse.foreign_key),
    has_one_foreign_type: typed_polymorphic_inverse.type.to_s,
    has_one_referenced_key: tuple(typed_polymorphic_inverse.active_record_primary_key),
    chain: [polymorphic_inverse.name.to_s]
  },
  delegated_type: {
    types: P205Entry.record_types,
    root_foreign_key: tuple(delegated_root.foreign_key),
    root_foreign_type: delegated_root.foreign_type.to_s,
    root_referenced_key: tuple(delegated_root.association_primary_key(P205Owner))
  }
}

FileUtils.mkdir_p(Rails.root.join('tmp/rails_mmd'))
File.write(Rails.root.join('tmp/rails_mmd/specialized_options_runtime.json'), "#{JSON.pretty_generate(payload)}\n")
