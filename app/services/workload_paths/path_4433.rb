# frozen_string_literal: true

module WorkloadPaths
  class Path4433
    INDEX = 4433
    MODEL_OFFSETS = [35, 89, 103, 32, 85].freeze
    SALT = 92087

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
