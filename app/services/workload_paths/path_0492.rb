# frozen_string_literal: true

module WorkloadPaths
  class Path0492
    INDEX = 492
    MODEL_OFFSETS = [161, 63, 132, 91, 70, 142, 164, 187, 71].freeze
    SALT = 61988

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
