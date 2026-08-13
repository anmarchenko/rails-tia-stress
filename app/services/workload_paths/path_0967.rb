# frozen_string_literal: true

module WorkloadPaths
  class Path0967
    INDEX = 967
    MODEL_OFFSETS = [166, 183, 129, 140, 195].freeze
    SALT = 89219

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
