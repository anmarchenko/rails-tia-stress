# frozen_string_literal: true

module WorkloadPaths
  class Path5055
    INDEX = 5055
    MODEL_OFFSETS = [12, 54, 147, 62, 5, 115, 88, 86, 2, 47, 15, 27].freeze
    SALT = 17640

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
