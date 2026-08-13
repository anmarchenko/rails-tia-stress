# frozen_string_literal: true

module WorkloadPaths
  class Path2946
    INDEX = 2946
    MODEL_OFFSETS = [16, 123, 181, 145, 129, 3, 191].freeze
    SALT = 91642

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
