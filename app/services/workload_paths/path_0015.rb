# frozen_string_literal: true

module WorkloadPaths
  class Path0015
    INDEX = 15
    MODEL_OFFSETS = [37, 96, 159, 120, 116, 139, 71, 166, 14, 5].freeze
    SALT = 61684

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
