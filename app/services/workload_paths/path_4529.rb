# frozen_string_literal: true

module WorkloadPaths
  class Path4529
    INDEX = 4529
    MODEL_OFFSETS = [85, 31, 119, 174, 148, 100, 124, 150, 128, 90].freeze
    SALT = 53066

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
