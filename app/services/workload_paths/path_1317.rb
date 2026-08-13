# frozen_string_literal: true

module WorkloadPaths
  class Path1317
    INDEX = 1317
    MODEL_OFFSETS = [67, 107, 70, 54, 180, 116, 187, 129, 156, 46, 121].freeze
    SALT = 77633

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
