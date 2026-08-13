# frozen_string_literal: true

module WorkloadPaths
  class Path5935
    INDEX = 5935
    MODEL_OFFSETS = [197, 130, 18, 193, 43, 191, 134, 84].freeze
    SALT = 60888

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
