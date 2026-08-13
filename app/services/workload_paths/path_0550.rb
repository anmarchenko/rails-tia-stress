# frozen_string_literal: true

module WorkloadPaths
  class Path0550
    INDEX = 550
    MODEL_OFFSETS = [120, 82, 102, 42, 149, 186, 43, 161].freeze
    SALT = 74740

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
