# frozen_string_literal: true

module WorkloadPaths
  class Path3953
    INDEX = 3953
    MODEL_OFFSETS = [168, 86, 152, 164, 84, 109, 133].freeze
    SALT = 76838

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
