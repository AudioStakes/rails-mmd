# frozen_string_literal: true

class P207Article < ApplicationRecord
  has_many :attachments, as: :attachable, class_name: 'P207Attachment', dependent: :nullify
end
