# frozen_string_literal: true

module WorkloadPaths
  class Path5968
    INDEX = 5968
    MODEL_OFFSETS = [197, 162, 71, 167, 49].freeze
    SALT = 61609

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
