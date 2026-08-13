# frozen_string_literal: true

module WorkloadPaths
  class Path4377
    INDEX = 4377
    MODEL_OFFSETS = [114, 78, 176, 82, 42, 23, 56].freeze
    SALT = 81438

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
