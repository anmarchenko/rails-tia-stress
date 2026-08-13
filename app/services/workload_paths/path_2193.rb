# frozen_string_literal: true

module WorkloadPaths
  class Path2193
    INDEX = 2193
    MODEL_OFFSETS = [170, 65, 76, 66, 111, 118, 192].freeze
    SALT = 79226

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
