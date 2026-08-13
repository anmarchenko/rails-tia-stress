# frozen_string_literal: true

module WorkloadPaths
  class Path1332
    INDEX = 1332
    MODEL_OFFSETS = [108, 116, 131, 60, 159, 180, 112, 88, 36, 51, 8].freeze
    SALT = 42214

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
