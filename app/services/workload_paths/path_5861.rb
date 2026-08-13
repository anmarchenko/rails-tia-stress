# frozen_string_literal: true

module WorkloadPaths
  class Path5861
    INDEX = 5861
    MODEL_OFFSETS = [123, 169, 39, 72, 109, 60, 15, 108, 155, 4, 42, 17].freeze
    SALT = 85868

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
