# frozen_string_literal: true

module WorkloadPaths
  class Path5235
    INDEX = 5235
    MODEL_OFFSETS = [148, 182, 172, 114, 0, 185, 82, 123, 52, 34, 29].freeze
    SALT = 61748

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
