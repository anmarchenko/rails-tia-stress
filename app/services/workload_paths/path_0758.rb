# frozen_string_literal: true

module WorkloadPaths
  class Path0758
    INDEX = 758
    MODEL_OFFSETS = [88, 157, 165, 70, 38, 23, 143, 40, 18, 12, 22].freeze
    SALT = 22776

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
