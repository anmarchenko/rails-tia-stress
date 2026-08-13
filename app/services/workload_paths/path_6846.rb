# frozen_string_literal: true

module WorkloadPaths
  class Path6846
    INDEX = 6846
    MODEL_OFFSETS = [160, 112, 111, 3, 147, 75, 45, 137, 64].freeze
    SALT = 88738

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
