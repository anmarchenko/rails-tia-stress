# frozen_string_literal: true

module WorkloadPaths
  class Path3273
    INDEX = 3273
    MODEL_OFFSETS = [128, 111, 72].freeze
    SALT = 12154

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
