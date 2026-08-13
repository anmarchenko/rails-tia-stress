# frozen_string_literal: true

module WorkloadPaths
  class Path5729
    INDEX = 5729
    MODEL_OFFSETS = [25, 17, 3, 30, 92, 103, 171, 128, 57, 70, 189, 32].freeze
    SALT = 37686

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
