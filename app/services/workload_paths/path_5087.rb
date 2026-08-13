# frozen_string_literal: true

module WorkloadPaths
  class Path5087
    INDEX = 5087
    MODEL_OFFSETS = [84, 69, 33, 0, 85, 88, 86, 83, 181].freeze
    SALT = 48741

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
