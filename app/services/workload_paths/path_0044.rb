# frozen_string_literal: true

module WorkloadPaths
  class Path0044
    INDEX = 44
    MODEL_OFFSETS = [188, 144, 138, 154, 113, 43].freeze
    SALT = 26226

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
