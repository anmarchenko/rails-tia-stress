# frozen_string_literal: true

module WorkloadPaths
  class Path5969
    INDEX = 5969
    MODEL_OFFSETS = [7, 157, 96, 168, 190, 71, 25, 101, 53].freeze
    SALT = 67095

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
