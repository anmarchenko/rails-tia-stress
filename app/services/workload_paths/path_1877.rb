# frozen_string_literal: true

module WorkloadPaths
  class Path1877
    INDEX = 1877
    MODEL_OFFSETS = [193, 120, 168, 181, 27, 156, 76, 18].freeze
    SALT = 83211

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
