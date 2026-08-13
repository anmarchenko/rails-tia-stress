# frozen_string_literal: true

module WorkloadPaths
  class Path5700
    INDEX = 5700
    MODEL_OFFSETS = [197, 99, 142, 135, 54, 147, 119, 32].freeze
    SALT = 93859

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
