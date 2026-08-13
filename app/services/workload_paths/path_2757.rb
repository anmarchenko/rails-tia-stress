# frozen_string_literal: true

module WorkloadPaths
  class Path2757
    INDEX = 2757
    MODEL_OFFSETS = [56, 86, 156, 117, 79, 61, 196, 145, 89, 100, 111, 112].freeze
    SALT = 65712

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
