# frozen_string_literal: true

module WorkloadPaths
  class Path0067
    INDEX = 67
    MODEL_OFFSETS = [166, 197, 66, 52, 9, 38, 186, 70].freeze
    SALT = 42491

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
