# frozen_string_literal: true

module WorkloadPaths
  class Path1989
    INDEX = 1989
    MODEL_OFFSETS = [14, 75, 188, 161].freeze
    SALT = 37771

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
