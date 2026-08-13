# frozen_string_literal: true

module WorkloadPaths
  class Path2134
    INDEX = 2134
    MODEL_OFFSETS = [138, 179, 118, 94, 133, 4, 102, 181, 76, 117, 15].freeze
    SALT = 23005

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
