# frozen_string_literal: true

module WorkloadPaths
  class Path4511
    INDEX = 4511
    MODEL_OFFSETS = [110, 19, 59, 183, 98, 134, 152, 133].freeze
    SALT = 37298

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
