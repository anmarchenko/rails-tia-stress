# frozen_string_literal: true

module WorkloadPaths
  class Path3577
    INDEX = 3577
    MODEL_OFFSETS = [94, 40, 35, 99, 125, 58, 97, 170, 19, 187, 176].freeze
    SALT = 11685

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
