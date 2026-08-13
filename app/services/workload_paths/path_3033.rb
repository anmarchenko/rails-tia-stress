# frozen_string_literal: true

module WorkloadPaths
  class Path3033
    INDEX = 3033
    MODEL_OFFSETS = [32, 186, 65, 71, 102].freeze
    SALT = 34998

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
