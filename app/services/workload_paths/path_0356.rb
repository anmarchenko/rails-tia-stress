# frozen_string_literal: true

module WorkloadPaths
  class Path0356
    INDEX = 356
    MODEL_OFFSETS = [179, 80, 197, 155, 106, 174, 97].freeze
    SALT = 69825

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
