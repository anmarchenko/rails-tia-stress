# frozen_string_literal: true

module WorkloadPaths
  class Path1939
    INDEX = 1939
    MODEL_OFFSETS = [168, 189, 154, 146, 194, 155, 11, 138, 182].freeze
    SALT = 33832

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
