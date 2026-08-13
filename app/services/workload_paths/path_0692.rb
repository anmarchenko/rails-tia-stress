# frozen_string_literal: true

module WorkloadPaths
  class Path0692
    INDEX = 692
    MODEL_OFFSETS = [170, 38, 91, 45, 140].freeze
    SALT = 41255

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
