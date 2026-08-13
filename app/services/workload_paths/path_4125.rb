# frozen_string_literal: true

module WorkloadPaths
  class Path4125
    INDEX = 4125
    MODEL_OFFSETS = [118, 124, 9, 68].freeze
    SALT = 92874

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
