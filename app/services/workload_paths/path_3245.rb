# frozen_string_literal: true

module WorkloadPaths
  class Path3245
    INDEX = 3245
    MODEL_OFFSETS = [51, 70, 190, 98, 43, 174, 166, 183, 89, 17, 92, 44].freeze
    SALT = 39661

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
