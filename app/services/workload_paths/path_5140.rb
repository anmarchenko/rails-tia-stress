# frozen_string_literal: true

module WorkloadPaths
  class Path5140
    INDEX = 5140
    MODEL_OFFSETS = [49, 139, 76, 57].freeze
    SALT = 70152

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
