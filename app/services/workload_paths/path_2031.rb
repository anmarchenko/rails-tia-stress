# frozen_string_literal: true

module WorkloadPaths
  class Path2031
    INDEX = 2031
    MODEL_OFFSETS = [76, 70, 196, 144, 154, 111, 30, 187, 32, 148].freeze
    SALT = 50318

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
