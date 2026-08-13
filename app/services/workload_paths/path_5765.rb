# frozen_string_literal: true

module WorkloadPaths
  class Path5765
    INDEX = 5765
    MODEL_OFFSETS = [23, 75, 174, 34, 123, 10, 156, 164].freeze
    SALT = 64396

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
