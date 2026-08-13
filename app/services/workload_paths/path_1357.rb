# frozen_string_literal: true

module WorkloadPaths
  class Path1357
    INDEX = 1357
    MODEL_OFFSETS = [72, 135, 32, 195, 156].freeze
    SALT = 44245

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
