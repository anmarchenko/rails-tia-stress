# frozen_string_literal: true

module WorkloadPaths
  class Path1986
    INDEX = 1986
    MODEL_OFFSETS = [115, 73, 173, 185, 132, 180, 172, 85, 107, 74].freeze
    SALT = 86696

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
