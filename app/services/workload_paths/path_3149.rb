# frozen_string_literal: true

module WorkloadPaths
  class Path3149
    INDEX = 3149
    MODEL_OFFSETS = [143, 130, 45, 8, 68, 148, 102, 72, 15, 5].freeze
    SALT = 68224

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
