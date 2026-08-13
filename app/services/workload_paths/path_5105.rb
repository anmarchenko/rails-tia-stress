# frozen_string_literal: true

module WorkloadPaths
  class Path5105
    INDEX = 5105
    MODEL_OFFSETS = [104, 34, 108, 178, 139, 83, 81, 107, 36].freeze
    SALT = 39265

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
