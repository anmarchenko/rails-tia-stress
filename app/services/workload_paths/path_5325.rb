# frozen_string_literal: true

module WorkloadPaths
  class Path5325
    INDEX = 5325
    MODEL_OFFSETS = [193, 124, 139, 76, 136, 60, 105, 57].freeze
    SALT = 84815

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
