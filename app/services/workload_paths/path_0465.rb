# frozen_string_literal: true

module WorkloadPaths
  class Path0465
    INDEX = 465
    MODEL_OFFSETS = [70, 167, 134, 64, 152, 121, 47, 18, 40].freeze
    SALT = 41203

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
