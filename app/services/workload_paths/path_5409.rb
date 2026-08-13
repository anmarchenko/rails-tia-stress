# frozen_string_literal: true

module WorkloadPaths
  class Path5409
    INDEX = 5409
    MODEL_OFFSETS = [8, 65, 67, 123, 147, 64, 55, 155, 43, 33, 156, 191].freeze
    SALT = 65808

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
