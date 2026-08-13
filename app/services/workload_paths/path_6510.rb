# frozen_string_literal: true

module WorkloadPaths
  class Path6510
    INDEX = 6510
    MODEL_OFFSETS = [130, 160, 175, 95, 127, 63, 109, 37, 54, 114, 4, 103].freeze
    SALT = 16968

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
