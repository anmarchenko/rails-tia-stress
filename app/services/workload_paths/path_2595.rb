# frozen_string_literal: true

module WorkloadPaths
  class Path2595
    INDEX = 2595
    MODEL_OFFSETS = [16, 9, 171, 194, 76, 48, 132, 80, 145, 185].freeze
    SALT = 28470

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
