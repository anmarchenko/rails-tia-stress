# frozen_string_literal: true

module WorkloadPaths
  class Path5852
    INDEX = 5852
    MODEL_OFFSETS = [128, 158, 166, 135, 154, 51, 1].freeze
    SALT = 97778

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
