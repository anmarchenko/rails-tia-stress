# frozen_string_literal: true

module WorkloadPaths
  class Path5511
    INDEX = 5511
    MODEL_OFFSETS = [110, 77, 26, 80, 6, 199].freeze
    SALT = 59603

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
