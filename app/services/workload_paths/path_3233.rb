# frozen_string_literal: true

module WorkloadPaths
  class Path3233
    INDEX = 3233
    MODEL_OFFSETS = [159, 131, 144, 30, 32].freeze
    SALT = 70030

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
