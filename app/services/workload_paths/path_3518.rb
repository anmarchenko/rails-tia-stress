# frozen_string_literal: true

module WorkloadPaths
  class Path3518
    INDEX = 3518
    MODEL_OFFSETS = [142, 178, 117, 148, 20, 177, 80, 115, 36, 26, 12].freeze
    SALT = 61773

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
