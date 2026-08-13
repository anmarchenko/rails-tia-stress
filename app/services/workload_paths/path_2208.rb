# frozen_string_literal: true

module WorkloadPaths
  class Path2208
    INDEX = 2208
    MODEL_OFFSETS = [20, 8, 188, 104, 7, 111, 67, 52].freeze
    SALT = 50612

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
