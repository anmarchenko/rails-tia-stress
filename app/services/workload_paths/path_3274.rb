# frozen_string_literal: true

module WorkloadPaths
  class Path3274
    INDEX = 3274
    MODEL_OFFSETS = [192, 159, 43, 95, 73, 180, 153, 83].freeze
    SALT = 37578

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
