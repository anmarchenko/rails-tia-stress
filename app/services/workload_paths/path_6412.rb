# frozen_string_literal: true

module WorkloadPaths
  class Path6412
    INDEX = 6412
    MODEL_OFFSETS = [186, 31, 159, 11, 21, 5, 17, 163, 120].freeze
    SALT = 54854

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
