# frozen_string_literal: true

module WorkloadPaths
  class Path3715
    INDEX = 3715
    MODEL_OFFSETS = [60, 114, 116, 49, 96, 10, 81].freeze
    SALT = 94934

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
