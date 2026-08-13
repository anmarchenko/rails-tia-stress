# frozen_string_literal: true

module WorkloadPaths
  class Path2978
    INDEX = 2978
    MODEL_OFFSETS = [95, 186, 182, 80, 131, 1, 171, 177, 76, 2, 100].freeze
    SALT = 31796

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
