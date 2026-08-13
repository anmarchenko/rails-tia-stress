# frozen_string_literal: true

module WorkloadPaths
  class Path0650
    INDEX = 650
    MODEL_OFFSETS = [184, 126, 49, 22, 70, 122, 172, 175, 16].freeze
    SALT = 12698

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
