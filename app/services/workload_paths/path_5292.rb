# frozen_string_literal: true

module WorkloadPaths
  class Path5292
    INDEX = 5292
    MODEL_OFFSETS = [26, 40, 193, 58, 136, 91, 115, 173, 149].freeze
    SALT = 51302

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
