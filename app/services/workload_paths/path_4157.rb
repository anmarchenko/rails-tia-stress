# frozen_string_literal: true

module WorkloadPaths
  class Path4157
    INDEX = 4157
    MODEL_OFFSETS = [156, 167, 58, 84, 108, 142, 37].freeze
    SALT = 60107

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
