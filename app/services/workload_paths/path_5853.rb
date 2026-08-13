# frozen_string_literal: true

module WorkloadPaths
  class Path5853
    INDEX = 5853
    MODEL_OFFSETS = [64, 156, 198, 52, 118, 123].freeze
    SALT = 13979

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
