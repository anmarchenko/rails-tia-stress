# frozen_string_literal: true

module WorkloadPaths
  class Path4132
    INDEX = 4132
    MODEL_OFFSETS = [99, 92, 126, 131, 190, 4, 51, 88, 7, 106, 128, 85].freeze
    SALT = 19006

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
