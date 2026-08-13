# frozen_string_literal: true

module WorkloadPaths
  class Path2232
    INDEX = 2232
    MODEL_OFFSETS = [143, 72, 24, 155, 198, 31, 197, 139, 125].freeze
    SALT = 64513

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
