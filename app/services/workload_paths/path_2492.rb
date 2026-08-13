# frozen_string_literal: true

module WorkloadPaths
  class Path2492
    INDEX = 2492
    MODEL_OFFSETS = [146, 138, 78, 189, 100, 183, 169, 106, 91].freeze
    SALT = 97510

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
