# frozen_string_literal: true

module WorkloadPaths
  class Path5928
    INDEX = 5928
    MODEL_OFFSETS = [186, 189, 127, 60].freeze
    SALT = 11648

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
