# frozen_string_literal: true

require 'active_record'
require 'fileutils'
require 'json'

def reflection_payload(model, association_name)
  reflection = model.reflect_on_association(association_name)
  {
    'macro' => reflection.macro.to_s,
    'class_name' => reflection.class_name,
    'name' => reflection.name.to_s,
    'polymorphic' => reflection.polymorphic?,
    'options' => reflection.options.slice(:dependent, :touch, :counter_cache)
  }
end

payload = {
  'rails_version' => ActiveRecord.version.to_s,
  'direct' => {
    'belongs_to' => reflection_payload(P207Member, :account),
    'has_many' => reflection_payload(P207Account, :members),
    'has_one' => reflection_payload(P207Account, :profile)
  },
  'through' => {
    'has_many' => reflection_payload(P207Account, :notes),
    'has_one' => reflection_payload(P207Account, :latest_note)
  }
}

FileUtils.mkdir_p(Rails.root.join('tmp/rails_mmd'))
File.write(Rails.root.join('tmp/rails_mmd/association_behavior_runtime.json'), "#{JSON.pretty_generate(payload)}\n")
