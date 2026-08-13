# frozen_string_literal: true

module WorkloadPaths
  class Path0110
    INDEX = 110
    MODEL_OFFSETS = [120, 109, 44, 154, 83, 4, 37, 187].freeze
    SALT = 33623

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
