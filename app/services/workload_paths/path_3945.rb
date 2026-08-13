# frozen_string_literal: true

module WorkloadPaths
  class Path3945
    INDEX = 3945
    MODEL_OFFSETS = [0, 52, 144, 187, 170, 178].freeze
    SALT = 48263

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
