# frozen_string_literal: true

module WorkloadPaths
  class Path5358
    INDEX = 5358
    MODEL_OFFSETS = [103, 19, 88, 47, 157, 45, 64, 177, 40].freeze
    SALT = 84594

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
