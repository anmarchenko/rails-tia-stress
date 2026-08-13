# frozen_string_literal: true

module WorkloadPaths
  class Path2819
    INDEX = 2819
    MODEL_OFFSETS = [29, 88, 26, 91, 18, 19, 130, 23, 121].freeze
    SALT = 92237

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
