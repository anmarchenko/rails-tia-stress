# frozen_string_literal: true

module WorkloadPaths
  class Path5899
    INDEX = 5899
    MODEL_OFFSETS = [105, 91, 98, 27, 54, 125].freeze
    SALT = 51681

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
