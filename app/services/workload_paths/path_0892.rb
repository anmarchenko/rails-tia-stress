# frozen_string_literal: true

module WorkloadPaths
  class Path0892
    INDEX = 892
    MODEL_OFFSETS = [91, 5, 146, 156, 87, 184, 147, 81, 56, 43].freeze
    SALT = 33241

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
