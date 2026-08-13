# frozen_string_literal: true

module WorkloadPaths
  class Path1423
    INDEX = 1423
    MODEL_OFFSETS = [34, 152, 22, 6, 12, 101, 100, 35].freeze
    SALT = 15813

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
