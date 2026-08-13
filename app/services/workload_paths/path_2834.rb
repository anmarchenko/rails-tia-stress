# frozen_string_literal: true

module WorkloadPaths
  class Path2834
    INDEX = 2834
    MODEL_OFFSETS = [185, 33, 45, 79, 195, 100, 102, 34, 190, 178, 75].freeze
    SALT = 37318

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
