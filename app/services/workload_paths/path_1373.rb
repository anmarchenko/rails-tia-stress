# frozen_string_literal: true

module WorkloadPaths
  class Path1373
    INDEX = 1373
    MODEL_OFFSETS = [172, 12, 189, 94, 84, 163, 185, 47, 105, 121].freeze
    SALT = 92754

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
