# frozen_string_literal: true

module WorkloadPaths
  class Path1511
    INDEX = 1511
    MODEL_OFFSETS = [93, 116, 2, 84, 110, 182, 178, 177, 51, 101, 186].freeze
    SALT = 65396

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
