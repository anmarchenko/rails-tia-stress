# frozen_string_literal: true

module WorkloadPaths
  class Path5783
    INDEX = 5783
    MODEL_OFFSETS = [182, 176, 32, 158, 48, 59, 162, 167, 6].freeze
    SALT = 15837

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
