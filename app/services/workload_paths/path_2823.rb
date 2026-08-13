# frozen_string_literal: true

module WorkloadPaths
  class Path2823
    INDEX = 2823
    MODEL_OFFSETS = [67, 22, 58, 179, 198, 82, 89, 10, 182, 44, 29].freeze
    SALT = 63796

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
