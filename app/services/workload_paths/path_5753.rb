# frozen_string_literal: true

module WorkloadPaths
  class Path5753
    INDEX = 5753
    MODEL_OFFSETS = [73, 8, 152, 137, 160, 178, 105, 116, 94].freeze
    SALT = 93452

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
