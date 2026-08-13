# frozen_string_literal: true

module WorkloadPaths
  class Path2513
    INDEX = 2513
    MODEL_OFFSETS = [197, 0, 116, 89, 138, 172, 36, 55, 112, 190, 132].freeze
    SALT = 69415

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
