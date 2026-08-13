# frozen_string_literal: true

module WorkloadPaths
  class Path0909
    INDEX = 909
    MODEL_OFFSETS = [189, 95, 108].freeze
    SALT = 21148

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
