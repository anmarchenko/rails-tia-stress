# frozen_string_literal: true

module WorkloadPaths
  class Path2908
    INDEX = 2908
    MODEL_OFFSETS = [184, 116, 162, 187, 107, 8, 161, 21].freeze
    SALT = 74970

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
