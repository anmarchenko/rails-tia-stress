# frozen_string_literal: true

module WorkloadPaths
  class Path3511
    INDEX = 3511
    MODEL_OFFSETS = [35, 173, 110, 103, 29, 195, 161, 89, 127].freeze
    SALT = 40693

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
