# frozen_string_literal: true

module WorkloadPaths
  class Path4989
    INDEX = 4989
    MODEL_OFFSETS = [58, 171, 134, 152, 188, 39, 81, 5, 19, 0].freeze
    SALT = 76138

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
