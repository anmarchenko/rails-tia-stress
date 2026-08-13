# frozen_string_literal: true

module WorkloadPaths
  class Path5892
    INDEX = 5892
    MODEL_OFFSETS = [130, 38, 123, 58, 68, 91, 183, 180, 138].freeze
    SALT = 87914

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
