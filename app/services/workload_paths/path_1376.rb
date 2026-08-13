# frozen_string_literal: true

module WorkloadPaths
  class Path1376
    INDEX = 1376
    MODEL_OFFSETS = [16, 13, 37, 129, 175, 159, 127, 169, 43, 186, 140].freeze
    SALT = 83346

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
