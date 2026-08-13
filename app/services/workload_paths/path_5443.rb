# frozen_string_literal: true

module WorkloadPaths
  class Path5443
    INDEX = 5443
    MODEL_OFFSETS = [145, 45, 42, 19, 115, 144, 197, 156].freeze
    SALT = 37390

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
