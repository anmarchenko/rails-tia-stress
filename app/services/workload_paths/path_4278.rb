# frozen_string_literal: true

module WorkloadPaths
  class Path4278
    INDEX = 4278
    MODEL_OFFSETS = [77, 123, 145, 27, 78, 15, 109, 40, 135, 105].freeze
    SALT = 83454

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
