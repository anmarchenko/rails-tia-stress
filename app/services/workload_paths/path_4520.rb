# frozen_string_literal: true

module WorkloadPaths
  class Path4520
    INDEX = 4520
    MODEL_OFFSETS = [39, 19, 87, 194, 119, 157, 83, 9, 51, 199, 187].freeze
    SALT = 53393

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
