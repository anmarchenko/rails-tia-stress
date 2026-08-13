# frozen_string_literal: true

module WorkloadPaths
  class Path1284
    INDEX = 1284
    MODEL_OFFSETS = [152, 148, 99, 184, 137, 136, 19, 83, 64, 168, 158].freeze
    SALT = 63965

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
