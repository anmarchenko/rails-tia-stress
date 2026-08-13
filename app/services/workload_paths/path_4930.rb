# frozen_string_literal: true

module WorkloadPaths
  class Path4930
    INDEX = 4930
    MODEL_OFFSETS = [99, 84, 188, 91, 101, 129, 30, 69, 40, 116, 15].freeze
    SALT = 15057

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
