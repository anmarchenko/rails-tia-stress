# frozen_string_literal: true

module WorkloadPaths
  class Path1207
    INDEX = 1207
    MODEL_OFFSETS = [16, 1, 145, 191, 187, 190, 6, 55].freeze
    SALT = 43821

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
