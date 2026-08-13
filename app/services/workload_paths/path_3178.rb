# frozen_string_literal: true

module WorkloadPaths
  class Path3178
    INDEX = 3178
    MODEL_OFFSETS = [114, 147, 180, 185, 177, 61, 138].freeze
    SALT = 57831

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
