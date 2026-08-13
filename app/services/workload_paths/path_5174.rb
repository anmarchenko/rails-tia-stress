# frozen_string_literal: true

module WorkloadPaths
  class Path5174
    INDEX = 5174
    MODEL_OFFSETS = [181, 173, 174, 180, 66].freeze
    SALT = 15759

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
