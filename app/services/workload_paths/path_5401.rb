# frozen_string_literal: true

module WorkloadPaths
  class Path5401
    INDEX = 5401
    MODEL_OFFSETS = [94, 54, 36, 92, 156, 0, 83].freeze
    SALT = 58031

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
