# frozen_string_literal: true

module WorkloadPaths
  class Path3819
    INDEX = 3819
    MODEL_OFFSETS = [170, 15, 175, 74, 44, 198, 18, 24, 137].freeze
    SALT = 18301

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
